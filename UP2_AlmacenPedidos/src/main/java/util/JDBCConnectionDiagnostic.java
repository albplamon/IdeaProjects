package util;

import util.DatabaseConnection;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/** SESIÓN 2. Diagnóstico de errores de conexión y SQLException. */
public class JDBCConnectionDiagnostic {

    public static void muestraErrorSQL(SQLException e) {
        System.err.println("Error en la operación con la base de datos.");
        System.err.println("Descripción: " + e.getMessage());
        System.err.println("SQLState: " + e.getSQLState());
        System.err.println("Código del motor: " + e.getErrorCode());

        SQLException siguiente = e.getNextException();
        while (siguiente != null) {
            System.err.println("Error asociado: " + siguiente.getMessage());
            siguiente = siguiente.getNextException();
        }
    }


}
