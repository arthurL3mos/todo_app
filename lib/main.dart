import 'package:flutter/material.dart';
import 'tarefa.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minhas Tarefas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo)
      ),
      home: const TodoPage(),
    );
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final List<Tarefa> _tarefas = [
    Tarefa(id: '1', titulo: 'Instalar o Flutter'),
    Tarefa(id: '2', titulo: 'Criar o primeiro app'),
  ];

  Widget _construirLista() {
    if (_tarefas.isEmpty) {
      return const Center(child: Text('Nenhuma tarefa adicionada'));
    }

    return ListView.builder(
      itemCount: _tarefas.length,
      itemBuilder: (context, index) {
        final tarefa = _tarefas[index];
        return ListTile(title: Text(tarefa.titulo));
      }
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas Tarefas')),
      body: _construirLista(),
    );
  }
}