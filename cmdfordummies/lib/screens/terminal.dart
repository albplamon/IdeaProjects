import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../models/comando.dart';

class TerminalScreen extends StatefulWidget {
  final bool principiante;
  const TerminalScreen({super.key, required this.principiante});

  @override
  State<TerminalScreen> createState() => _TerminalScreenState();
}

class _TerminalScreenState extends State<TerminalScreen> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final List<String> _lineas = [];
  List<Comando> _comandos = [];
  bool _panelVisible = true;

  static const _prompt = r'C:\Users\Ana>';

  @override
  void initState() {
    super.initState();
    _lineas.addAll([
      'CMD for Dummies',
      'Escribe help para ver los comandos.',
      '',
    ]);
    _cargar();
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _cargar() async {
    final texto = await rootBundle.loadString('assets/comandos.json');
    final lista = jsonDecode(texto) as List;
    setState(() {
      _comandos = lista.map((e) => Comando.fromJson(e)).toList();
    });
  }

  void _bajarAlFinal() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.jumpTo(_scroll.position.maxScrollExtent);
      }
    });
  }

  void _ejecutar() {
    final entrada = _input.text.trim();
    if (entrada.isEmpty) return;

    final nombre = entrada.split(' ').first.toLowerCase();

    setState(() {
      if (nombre == 'cls') {
        _lineas.clear();
        return;
      }

      _lineas.add('$_prompt$entrada');

      if (nombre == 'help') {
        _lineas.add('Comandos disponibles:');
        for (final c in _comandos) {
          _lineas.add('  ${c.nombre.padRight(12)} ${c.descripcion}');
        }
        _lineas.add('  ${'cls'.padRight(12)} Limpia la pantalla.');
      } else {
        final c = _comandos.where((c) => c.nombre == nombre).firstOrNull;
        if (c == null) {
          _lineas.add(
              "'$nombre' no se reconoce como un comando interno o externo, "
              'programa o archivo por lotes ejecutable.');
        } else {
          if (c.salida.isNotEmpty) _lineas.add(c.salida);
          if (widget.principiante) {
            _lineas.add('💡 ${c.descripcion}');
          }
        }
      }
      _lineas.add('');
    });

    _bajarAlFinal();
  }

  void _elegirComando(String nombre) {
    _input.text = nombre;
    _input.selection = TextSelection.collapsed(offset: nombre.length);
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      ('help', 'Muestra los comandos disponibles.'),
      ..._comandos.map((c) => (c.nombre, c.descripcion)),
      ('cls', 'Limpia la pantalla.'),
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(widget.principiante
            ? 'CMD for Dummies · Principiante'
            : 'CMD for Dummies · Avanzado'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Terminal + entrada
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 0, 0, 0),
                        border: Border.all(color: Colors.cyan, width: 1.5),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: SingleChildScrollView(
                        controller: _scroll,
                        child: SizedBox(
                          width: double.infinity,
                          child: SelectableText(
                            _lineas.join('\n'),
                            style: const TextStyle(
                                fontFamily: 'monospace', fontSize: 13, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _input,
                          onSubmitted: (_) => _ejecutar(),
                          autocorrect: false,
                          enableSuggestions: false,
                          style: const TextStyle(fontFamily: 'monospace'),
                          decoration: const InputDecoration(
                            hintText: 'Escribe un comando...',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _ejecutar,
                        child: const Text('Ejecutar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Pestaña para mostrar/ocultar el panel
            GestureDetector(
              onTap: () => setState(() => _panelVisible = !_panelVisible),
              child: Container(
                width: 15,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 120, 127, 165),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _panelVisible ? Icons.chevron_right : Icons.chevron_left,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),

            // Panel de comandos (animado)
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              child: _panelVisible
                  ? SizedBox(
                      width: widget.principiante ? 150 : 100,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: ListView.builder(
                          itemCount: items.length,
                          itemBuilder: (_, i) => ListTile(
                            dense: true,
                            title: Text(
                              items[i].$1,
                              style: const TextStyle(fontFamily: 'monospace'),
                            ),
                            subtitle: widget.principiante
                                ? Text(items[i].$2,
                                    style: const TextStyle(fontSize: 10))
                                : null,
                            onTap: () => _elegirComando(items[i].$1),
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}