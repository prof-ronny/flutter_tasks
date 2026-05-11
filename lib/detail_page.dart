import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tarefa =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(title: const Text('Detalhe')),
      body: Center(
        child: Hero(
          tag: tarefa['_id'],
          child: Material(
            color: Colors.transparent,
            child: Text(tarefa['title'], style: const TextStyle(fontSize: 32)),
          ),
        ),
      ),
    );
  }
}
