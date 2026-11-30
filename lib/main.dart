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
  final List<Tarefa> _tarefas = [];
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

// ADICIONAR UMA TAREFA
  void _adicionarTarefa() {
    final titulo = _controller.text.trim();
    if (titulo.isEmpty) return;

    setState(() {
      _tarefas.add(
        Tarefa(
          id: DateTime.now().microsecondsSinceEpoch.toString(), 
          titulo: titulo
        ),
      );
    });

    _controller.clear();

  }

// EXCLUIR UMA TAREFA
  void _removerTarefa(Tarefa tarefa) {
    setState(() {
      _tarefas.remove(tarefa);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('"${tarefa.titulo}" removida')),
    );
  }

// MUDAR O STATUS DE UMA TAREFA COMO MARCADA OU NÃO
  void _alternarTarefa(Tarefa tarefa) {
    setState(() {
      tarefa.feita = !tarefa.feita;
    });
  }

// GERAR A LISTA DO TODO LIST
  Widget _construirLista() {
    if (_tarefas.isEmpty) {
      return const Center(child: Text('Nenhuma tarefa adicionada'));
    }

    return ListView.builder(
      itemCount: _tarefas.length,
      itemBuilder: (context, index) {
        final tarefa = _tarefas[index];
        return Dismissible(
          key: ValueKey(tarefa.id), 
          direction: DismissDirection.endToStart,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 16),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) => _removerTarefa(tarefa),
          child: CheckboxListTile(
              value: tarefa.feita, 
              onChanged: (_) => _alternarTarefa(tarefa),
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                tarefa.titulo,
                style: TextStyle(
                  decoration: tarefa.feita ? TextDecoration.lineThrough : TextDecoration.none,
                  color: tarefa.feita ? Colors.grey : null,
                ),
              ),
          ),
        );
      },
    );
    
  
    // Estrutura Antiga
    // return ListView.builder(
    //   itemCount: _tarefas.length,
    //   itemBuilder: (context, index) {
    //     final tarefa = _tarefas[index];
    //     return CheckboxListTile(
    //       value: tarefa.feita, 
    //       onChanged: (_) => _alternarTarefa(tarefa),
    //       controlAffinity: ListTileControlAffinity.leading,
    //       title: Text(
    //         tarefa.titulo,
    //         style: TextStyle(
    //           decoration: tarefa.feita ? TextDecoration.lineThrough : TextDecoration.none,
    //           color: tarefa.feita ? Colors.grey : null,
    //         ),
    //       ),
    //     );
    //   }
    // );
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas Tarefas')),
      // body: _construirLista(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Nova tarefa',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _adicionarTarefa(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _adicionarTarefa,
                  child: const Text('Adicionar'),
                ),
              ],
            ),
          ),
          Expanded(child: _construirLista()),
        ],
      ),
    );
  }
}