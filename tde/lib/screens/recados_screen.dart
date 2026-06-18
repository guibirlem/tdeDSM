import 'package:flutter/material.dart';
import '../models/recado.dart';
import '../services/recado_service.dart';

class RecadosScreen extends StatefulWidget {
  const RecadosScreen({super.key});

  @override
  State<RecadosScreen> createState() => _RecadosScreenState();
}

class _RecadosScreenState extends State<RecadosScreen> {
  final _service = RecadoService();
  late Future<List<Recado>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.listar();
  }

  void _recarregar() {
    setState(() => _future = _service.listar());
  }

  void _abrirDialogo() {
    final textoCtrl = TextEditingController();
    final autorCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Novo Recado'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: textoCtrl,
              decoration: const InputDecoration(labelText: 'Recado'),
              autofocus: true,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: autorCtrl,
              decoration: const InputDecoration(labelText: 'Autor'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () async {
              await _service.criar(Recado(
                texto: textoCtrl.text.trim(),
                autor: autorCtrl.text.trim(),
              ));
              Navigator.pop(context);
              _recarregar();
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mural de Recados')),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirDialogo,
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Recado>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Erro ao carregar recados.'));
          }
          final recados = snapshot.data ?? [];
          if (recados.isEmpty) {
            return const Center(child: Text('Nenhum recado ainda.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: recados.length,
            itemBuilder: (context, index) {
              final recado = recados[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(recado.texto),
                  subtitle: Text('— ${recado.autor}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
