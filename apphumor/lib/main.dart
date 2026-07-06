import 'package:flutter/material.dart';

void main() {
  runApp(const MoodApp());
}

class MoodApp extends StatelessWidget {
  const MoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mood App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color cor = Colors.grey.shade300;
  double tamanho = 180;
  double borda = 20;

  IconData icone = Icons.sentiment_neutral;
  String texto = "Escolha um humor";
  String mensagem = "";

  bool mostrarMensagem = false;

  void escolherHumor(String humor) {
    setState(() {
      mostrarMensagem = false;

      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted) {
          setState(() {
            mostrarMensagem = true;
          });
        }
      });

      switch (humor) {
        case "Feliz":
          cor = Colors.yellow;
          tamanho = 220;
          borda = 40;
          icone = Icons.sentiment_very_satisfied;
          texto = "Hoje estou feliz!";
          mensagem = "Que bom ver essa energia positiva!";
          break;

        case "Calmo":
          cor = Colors.lightBlue;
          tamanho = 190;
          borda = 80;
          icone = Icons.cloud;
          texto = "Momento de tranquilidade.";
          mensagem = "Respire fundo e aproveite a paz.";
          break;

        case "Animado":
          cor = Colors.orange;
          tamanho = 240;
          borda = 15;
          icone = Icons.bolt;
          texto = "Energia total!";
          mensagem = "Você está pronto para qualquer desafio!";
          break;
      }
    });
  }

  Widget botaoHumor(String humor) {
    return ElevatedButton(
      onPressed: () => escolherHumor(humor),
      child: Text(humor),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mood App"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Como você está se sentindo hoje?",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                botaoHumor("Feliz"),
                botaoHumor("Calmo"),
                botaoHumor("Animado"),
              ],
            ),

            const SizedBox(height: 30),

            AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              width: tamanho,
              height: tamanho,
              decoration: BoxDecoration(
                color: cor,
                borderRadius: BorderRadius.circular(borda),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icone,
                    size: 70,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      texto,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            AnimatedOpacity(
              opacity: mostrarMensagem ? 1 : 0,
              duration: const Duration(milliseconds: 700),
              child: Text(
                mensagem,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}