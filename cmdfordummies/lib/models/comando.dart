class Comando {
  final String nombre;
  final String descripcion;
  final String ejemplo;
  final String salida;

  Comando({
    required this.nombre,
    required this.descripcion,
    required this.ejemplo,
    required this.salida,
  });

  factory Comando.fromJson(Map<String, dynamic> json) {
    return Comando(
      nombre: json['nombre'],
      descripcion: json['descripcion'],
      ejemplo: json['ejemplo'],
      salida: json['salida'],
    );
  }
}