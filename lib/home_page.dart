import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //area de estado onde ficam as variaveis que controlam o comportamento da tela
  final TextEditingController controller = TextEditingController();
  List<Map<String, dynamic>> tarefas = [];

  //area de metodos onde ficam as funcoes que controlam o comportamento da tela
  Future<void> buscarTarefas() async {
    final response = await http.get(
      Uri.parse('https://api-tarefas-da37.onrender.com/tasks'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        tarefas = List<Map<String, dynamic>>.from(data);
      });
    }
  }

  Future<void> adicionarTarefa(String titulo) async {
    await http.post(
      Uri.parse('https://api-tarefas-da37.onrender.com/tasks'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'title': titulo, 'done': false}),
    );

    controller.clear();
    buscarTarefas();
  }

  @override
  void initState() {
    super.initState();
    buscarTarefas();
  }

  //area de ciclo de vida onde ficam os metodos que controlam o ciclo de vida da tela
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Tasks')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: 'Digite uma tarefa',
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      adicionarTarefa(controller.text);
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tarefas.length,
              itemBuilder: (context, index) {
                final tarefa = tarefas[index];
                return ListTile(
                  title: Hero(
                    tag: tarefa['_id'],
                    child: Material(
                      color: Colors.transparent,
                      child: Text(tarefa['title'] ?? ''),
                    ),
                  ),
                  trailing: Icon(
                    tarefa['done'] == true
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                  ),

                  onTap: () {
                    Navigator.pushNamed(context, '/detail', arguments: tarefa);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
