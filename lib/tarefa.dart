class Tarefa {
  final String id;
  final String titulo;
  bool feita;

  Tarefa({required this.id, required this.titulo, this.feita = false});
}