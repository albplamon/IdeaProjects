package dao;

import model.Pedido;
import util.DatabaseConnection;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;


public class pedidoDAO {

    public boolean procesarPedido(Pedido pedido, int stockActualProducto){

        String sql = "INSERT INTO Pedido (idCliente, fecha, status, idProducto, cantidad) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {


            ps.setInt(1, pedido.getIdCliente());
            ps.setTimestamp(2, Timestamp.valueOf(pedido.getFecha()));
            ps.setString(3, pedido.getStatus());
            ps.setInt(4, pedido.getIdProducto());
            ps.setInt(5, stockActualProducto);

            if(!comprobarPedido(pedido.getIdCliente(), pedido.getIdProducto(), pedido.getStatus(), pedido.getIdPedido())){
                System.out.println("Pedido ya en la base de datos con estado pendiente");
                return false;
            }
            int filas = ps.executeUpdate();
            if (filas != 1) {
                return false;
            }

            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    pedido.setIdPedido(rs.getInt(1));
                }
            }
            return true;
        } catch (IOException | SQLException e) {
            System.err.println("Error al procesar pedido: " + e.getMessage());
            return false;
        }
    }
    public boolean actualizarEstado(int idPedido, String estado){
        String sql = "UPDATE Pedido SET status = ? WHERE idPedido = ?";

        try(Connection con = DatabaseConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){

            ps.setString(1, estado);
            ps.setInt(2, idPedido);

            int filas = ps.executeUpdate();

            return filas > 0;
        } catch (IOException | SQLException e) {
            System.err.println("Error al actualizar estado: " + e.getMessage());
            return false;
        }

    }
    public List<Pedido> historialPedidos(int idCliente){
        String sql = "SELECT * from PEDIDO where idCliente = ?";

        List<Pedido> listaHistorial = new ArrayList<>();

        try(Connection con = DatabaseConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){

            ps.setInt(1, idCliente);

            try(ResultSet rs = ps.executeQuery()){
                while(rs.next()){
                    Pedido pedido = new Pedido(
                            rs.getInt(1),
                            rs.getInt(2),
                            rs.getInt(3),
                            LocalDateTime.parse((CharSequence) rs.getDate(4)),
                            rs.getString(5)
                    );
                    listaHistorial.add(pedido);

                }

            }
            return listaHistorial;
        } catch (SQLException | IOException e ) {
            System.err.println("Error al recuperar Historial: " + e.getMessage());
            return null;
        }
    }

    public boolean comprobarPedido(int idCliente, int idProducto, String estado, int idPedido){
        String sql = "SELECT * from PEDIDO where idCliente = ? AND idProducto = ? AND status = ? ANd idPedido = ?";

        try(Connection con = DatabaseConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){

            ps.setInt(1, idCliente);
            ps.setInt(2, idProducto);
            ps.setString(3, estado);
            ps.setInt(4, idPedido);

            try(ResultSet rs = ps.executeQuery()){
                if(rs.next()){
                    return true;
                }
            }
            return false;
        } catch (SQLException | IOException e ) {
            System.err.println("Error al recuperar Historial: " + e.getMessage());
            return false;
        }
    }
}
