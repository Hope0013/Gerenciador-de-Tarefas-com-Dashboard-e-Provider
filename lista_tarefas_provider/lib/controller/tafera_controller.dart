import 'package:flutter/material.dart';
import 'package:lista_tarefas_provider/model/tarefas.dart';

class TarefaController extends ChangeNotifier {
  // ChangeNotifier -> Classe do provider
  // Tarefas controller esta herdando elementos do Changenotifier
  // Herda o método notifierListener

  // Atributos
  List<Tarefa> _tarefas = []; // Atributo privado -> _tarefa

  // Getter
  List<Tarefa> get tarefas => _tarefas;

  // Método Crud
  void criarTarefa(String titulo) {
    // Verifica se o título não está vazio
    if (titulo.trim().isEmpty) return;

    _tarefas.add(Tarefa(titulo: titulo.trim()));

    notifyListeners();
  }

  void alterarTarefa(int index) {
    // Inverte o valor da booleana com "!"
    _tarefas[index].concluida = !_tarefas[index].concluida;
    notifyListeners();
  }

  void removerTarefa(int index) {
    // Busca a tarefa e remove da lista
    _tarefas.removeAt(index);
    notifyListeners();
  }

  int get totalTarefas => _tarefas.length;

  int get totalTarefasConcluidas =>
      _tarefas.where((tarefa) => tarefa.concluida).length;

  int get totalTarefasPendentes =>
      _tarefas.where((tarefa) => !tarefa.concluida).length;

  double get porcentagemTarefasConcluidas {
    if (_tarefas.isEmpty) return 0;
    return (totalTarefasConcluidas / totalTarefas) * 100;
  }
}
