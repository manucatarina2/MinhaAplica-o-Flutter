import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minha Aplicação',
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _textoNome = '';

  void _clicouBotaoTerminal() {
    print("===================================");
    print("Botão pressionado!");
    print("===================================");
    debugPrint("Mensagem do botão terminal");
  }

  void _clicouBotaoNome() {
    setState(() {
      _textoNome = 'Manu Linda';
    });
    print("Nome exibido: Manu Linda");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minha Aplicação de Boas-Vindas'),
        backgroundColor: Colors.pink,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              print("Ícone do coração clicado!");
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Coração clicado!')),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Minha primeira aplicação Flutter',
              style: TextStyle(fontSize: 18, color: Colors.pink),
            ),
            const SizedBox(height: 20),
            const Text(
              'Bem-vindo ao mundo Flutter!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            if (_textoNome.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  _textoNome,
                  style: const TextStyle(
                    fontSize: 28, 
                    fontWeight: FontWeight.bold, 
                    color: Colors.pink
                  ),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _clicouBotaoNome,
            child: const Icon(Icons.person),
            tooltip: 'Mostrar meu nome',
            backgroundColor: Colors.pink,
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            onPressed: _clicouBotaoTerminal,
            child: const Icon(Icons.terminal),
            tooltip: 'Exibir no terminal',
            backgroundColor: Colors.pink,
          ),
        ],
      ),
    );
  }
}