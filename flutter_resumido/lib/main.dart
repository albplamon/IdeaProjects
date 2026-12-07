import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String baseUrl =
    'https://healthys-express-backend-production.up.railway.app';

// Endpoints disponibles. Para añadir uno nuevo (por ejemplo
// '/api/entrants/algunTipo') basta con añadirlo a esta lista.
const List<String> endpoints = [
  '/api/entrants',
  '/api/principals',
  '/api/begudes',
];

// Función asíncrona que consulta la API a partir del URI
Future<dynamic> fetchData(String uri) async {
  final response = await http.get(Uri.parse('$baseUrl$uri'));

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Error ${response.statusCode}');
  }
}

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaInicio(),
    );
  }
}

// Navega a la pantalla única pasándole el URI como argumento
void irA(BuildContext context, String uri) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => PantallaApi(uri: uri)),
  );
}

// ---------------------------------------------------------------
// PANTALLA DE INICIO: un botón por endpoint
// ---------------------------------------------------------------
class PantallaInicio extends StatefulWidget {
  const PantallaInicio({super.key});

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {
  final List<Color> colores = [
    Colors.white,
    Colors.amber,
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.orange,
  ];
  int indice = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colores[indice],
      appBar: AppBar(title: const Text("Healthy's")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => setState(() {
                indice = (indice + 1) % colores.length;
              }),
              child: const Text('Cambiar color'),
            ),
            const SizedBox(height: 24),
            // Un botón por cada endpoint, todos a la misma pantalla
            ...endpoints.map(
              (uri) => ElevatedButton(
                onPressed: () => irA(context, uri),
                child: Text('Ir a $uri'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// PANTALLA ÚNICA: recibe el URI por el constructor
// ---------------------------------------------------------------
class PantallaApi extends StatefulWidget {
  final String uri;
  const PantallaApi({required this.uri, super.key});

  @override
  State<PantallaApi> createState() => _PantallaApiState();
}

class _PantallaApiState extends State<PantallaApi> {
  late final Future<dynamic> _future;

  @override
  void initState() {
    super.initState();
    _future = fetchData(widget.uri); // se llama una sola vez
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.uri)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Botones push hacia los demás endpoints (misma pantalla,
            // distinto argumento)
            Wrap(
              spacing: 8,
              children: endpoints
                  .where((uri) => uri != widget.uri)
                  .map((uri) => ElevatedButton(
                        onPressed: () => irA(context, uri),
                        child: Text(uri),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 16),
            _resultado(),
            const SizedBox(height: 8),
            // pop: vuelve a la pantalla anterior
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Volver'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  // FutureBuilder con los datos en tarjetas
  Widget _resultado() {
    return FutureBuilder(
      future: _future,
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.hasError) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Error: ${snapshot.error}'),
            ),
          );
        }

        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: CircularProgressIndicator(),
          );
        }

        final data = snapshot.data;
        final List items = data is List ? data : [data];

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: items.map<Widget>((item) => _tarjeta(item)).toList(),
          ),
        );
      },
    );
  }

  Widget _tarjeta(dynamic item) {
    if (item is! Map || item.isEmpty) {
      return Card(child: ListTile(title: Text(item.toString())));
    }

    final campos = item.entries.toList();
    final titulo =
        item['name'] ?? item['nom'] ?? item['nombre'] ?? campos.first.value;

    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(child: Icon(Icons.restaurant)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo.toString(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...campos.map((c) => Text(
                        '${c.key}: ${c.value}',
                        style: TextStyle(color: Colors.grey[700]),
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}