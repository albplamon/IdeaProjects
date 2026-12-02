import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../models/comando.dart';

class ListaComandos extends StatefulWidget {
  const ListaComandos({super.key});

  @override
  State<ListaComandos> createState() => _ListaComandosState();
}

class _ListaComandosState extends State<ListaComandos> {
  List<Comando> comandos = [];

  @override
  void initState() {
    super.initState();
    cargarComandos();
  }

  Future<void> cargarComandos() async {
    final texto = await rootBundle.loadString('assets/comandos.json');
    final lista = jsonDecode(texto) as List;
    setState(() {
      comandos = lista.map((e) => Comando.fromJson(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CMD para dummies')),
      body: ListView.builder(
        itemCount: comandos.length,
        itemBuilder: (context, i) {
          final c = comandos[i];
          return ListTile(
            title: Text(c.nombre,
                style: const TextStyle(fontFamily: 'monospace')),
            subtitle: Text(c.descripcion),
          );
        },
      ),
    );
  }
}