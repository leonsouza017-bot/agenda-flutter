import 'package:flutter/material.dart';

class TasksPage extends StatefulWidget {
  final DateTime dataSelecionada;

  const TasksPage({super.key, required this.dataSelecionada});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends
State<TasksPage> {
  List<Map<String, dynamic>> tarefas = [];

  final TextEditingController controller = 
  TextEditingController();

  void ordenarTarefas() {
    tarefas.sort((a, b) {
      if (a['concluida'] == b['concluida']) {
        return a['titulo'].toLowerCase().compareTo(b['titulo'].toLowerCase()
      );
    }
      return a['concluida'] ? 1 : -1;
    });
    }

  void adicionarTarefa(String texto) {
    setState(() {
      tarefas.add({
        'titulo': texto, 'concluida': false,
    });
   
   ordenarTarefas();
    });

  controller.clear();
}

void removerTarefa(int index) {
  setState(() {
    tarefas.removeAt(index);
  });
}

void toggleTarefa(int index) {
  setState(() {
    tarefas[index]['concluida'] = !
    tarefas[index]['concluida'];
    ordenarTarefas();
  });
}

@override
void dispose() {
  controller.dispose();
  super.dispose();
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xFF8EFFF),
    appBar: AppBar(
      title: Text( 
      'Tarefas - ${widget.dataSelecionada.day}/${widget.dataSelecionada.month}/${widget.dataSelecionada.year}',
    ),
      backgroundColor: const Color(0xFFD946EF),
      foregroundColor: Colors.white,
    ),
    body: Column(
      children: [
        Padding(
         padding:  const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: 'Digite uma tarefa',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5B0E8B),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  if
                  (controller.text.trim().isNotEmpty) {
                    adicionarTarefa(controller.text.trim());
                  }
                },
                child: const Text('Adicionar'),
              ),
            ],
          ),
        ),

        Expanded(
          child: tarefas.isEmpty ? const Center(
            child: Text('Nenhuma tarefa adicionada ainda',
            style: TextStyle(fontSize: 18),
            ),
          )
         : ListView.builder(
            itemCount: tarefas.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: Checkbox(value: tarefas[index]['concluida'],
                  onChanged: (value) {
                    toggleTarefa(index);
                  },
                  ),
                  title: Text(
                    tarefas[index]['titulo'],
                    style: TextStyle(fontSize: 16,
                    decoration: tarefas[index]['concluida'] ?
                    TextDecoration.lineThrough : null,
                    color: tarefas[index]['concluida'] ? 
                    Colors.grey : Colors.black,
                    ),
                  ),
                  trailing: IconButton(icon: 
                  const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    removerTarefa(index);
                 },
                ),
               ),
              );
            },
          ),
         ),
        ],
      ),
    );
  }
}
