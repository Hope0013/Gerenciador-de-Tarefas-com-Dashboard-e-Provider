import 'package:flutter/material.dart';
import 'package:lista_tarefas_provider/controller/tafera_controller.dart';
import 'package:lista_tarefas_provider/view/dashboard_page.dart';
import 'package:provider/provider.dart';

class TarefasPage extends StatefulWidget {
  const TarefasPage({super.key});

  @override
  State<TarefasPage> createState() => _TarefasPageState();
}

class _TarefasPageState extends State<TarefasPage> {
  // Atributos

  // Final -> Valor declarado pode ser alterado uma vez
  final TextEditingController tarefaInput = TextEditingController();

  // Controller => Controller opera a interface do usuário e envia as solicitações para o model
  
  @override
  Widget build(BuildContext context) {
  final tarefaController = Provider.of<TarefaController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Gerenciador de Tarefas"), 
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (_)=> DashboardPage()));
          }, icon: Icon(Icons.arrow_forward))
        ],),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            TextField(
              controller: tarefaInput,
              decoration: InputDecoration(
                // LabelText = Placeholder
                labelText: "Digite a Tarefa...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8)
                ),
                suffixIcon: IconButton(
                  onPressed: (){
                    tarefaController.criarTarefa(tarefaInput.text);
                    tarefaInput.clear();
                    },
                  icon: Icon(Icons.add))
              ),
            ),

           Expanded(
              child: tarefaController.tarefas.isEmpty
              ? Center(child: Text("Lista de Tarefas Vazia"),)
              : ListView.builder(
                itemCount: tarefaController.tarefas.length,
                itemBuilder: (context,index){
                  final tarefa = tarefaController.tarefas[index];
                  return Card(
                    elevation: 3,
                    margin: EdgeInsets.all(4),
                    child: ListTile(
                      leading: Checkbox(
                        value: tarefa.concluida,
                        //(_) => checkbox independe do value, o que importa é a ação de clicar 
                        onChanged: (_){
                          tarefaController.alterarTarefa(index);
                        }),
                      title: Text(tarefa.titulo, style: TextStyle(
                        decoration: tarefa.concluida
                        ? TextDecoration.lineThrough
                        : TextDecoration.none 
                      ),),
                      subtitle: Text(
                        tarefa.concluida ? "Concluída" : "Pendente"
                      ),

                      trailing: IconButton(
                        onPressed: ()=> tarefaController.removerTarefa(index), 
                        icon: Icon(Icons.delete, color: Colors.red)),
                    ),
                  );
                }
                )
              )
          ],
        ),),
    );
  }
}