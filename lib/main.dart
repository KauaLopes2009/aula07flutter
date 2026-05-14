import 'package:flutter/material.dart';
import 'database.dart';
import 'model/filme_model.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("CineFlutter"),
          backgroundColor: Colors.blueAccent,
        ),
        body: const ListaFilmes(),
      ),
    );
  }
}

class ListaFilmes extends StatefulWidget {
  const ListaFilmes({super.key});

  @override
  State<ListaFilmes> createState() => _ListaFilmesState();
}

class _ListaFilmesState extends State<ListaFilmes> {
  final List<Filme> filmes = Database.getFilmes();

  Color getColorPorNota(double nota) {
    if (nota > 8.5) {
      return Colors.green[100]!;
    } else if (nota > 5.0) {
      return Colors.yellow[100]!;
    } else {
      return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: filmes.length,
      itemBuilder: (context, index) {
        final filme = filmes[index];

        return Card(
          color: getColorPorNota(filme.imdb),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 3,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            contentPadding: const EdgeInsets.all(10),
            leading: const Icon(Icons.movie, color: Colors.blueAccent),
            title: Text(
              filme.titulo,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Ano: ${filme.anoLancamento}'),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: Colors.orange, size: 20),
                Text(
                  filme.imdb.toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            onTap: () {
              print('Clicou em: ${filme.titulo}');
            },
            onLongPress: () {
              print('Você clicou LongPress no filme ${filme.titulo}');
            },
          ),
        );
      },
    );
  }
}