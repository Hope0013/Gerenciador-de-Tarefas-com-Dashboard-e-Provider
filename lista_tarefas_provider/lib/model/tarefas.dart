//Modelagem dos dados

class Tarefa {
  // Atributos
  String titulo; // Armazena o título da tarefa
  bool concluida; // Armazena o status da tarefa
  // DateTime armazena informações de data
  DateTime dataCriacao;

  // Constructor Padrão
  // Tarefa(String titulo, bool conluida, DateTime criacao) {
  //   this.titulo = titulo;
  //   this.concluida = false;
  //   this.criacao = DateTime.now();
  // }

  // Constructor Resumido
  Tarefa({
    required this.titulo,
    this.concluida = false,
    DateTime? dataCriacao,}) : dataCriacao = dataCriacao ?? DateTime.now();
    // Se a data de criação for nula, atribui a data atual
  
  // Classe de modelagem de dados, toda tarefa criada é um objeto da classe Tarefa
  // Toda tarefa tem título, status e uma data de criação

}
