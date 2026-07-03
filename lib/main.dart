import 'package:flutter/material.dart';

void main() {
  runApp(const BibliotecaApp());
}

class BibliotecaApp extends StatelessWidget {
  const BibliotecaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Biblioteca',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BibliotecaScreen(),
    );
  }
}

class Libro {
  String titulo;
  String genero;

  Libro(this.titulo, this.genero);
}

class BibliotecaScreen extends StatefulWidget {
  const BibliotecaScreen({super.key});

  @override
  State<BibliotecaScreen> createState() => _BibliotecaScreenState();
}

class _BibliotecaScreenState extends State<BibliotecaScreen> {
  final List<Libro> libros = [
    Libro("Harry Potter", "Ficción"),
    Libro("El Principito", "Ficción"),
    Libro("Sapiens", "No Ficción"),
    Libro("Hábitos Atómicos", "No Ficción"),
  ];

  final TextEditingController controlador = TextEditingController();
  String generoSeleccionado = "Ficción";

  void agregarLibro() {
    if (controlador.text.isNotEmpty) {
      setState(() {
        libros.add(Libro(controlador.text, generoSeleccionado));
        controlador.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Libro> ficcion =
        libros.where((l) => l.genero == "Ficción").toList();

    List<Libro> noFiccion =
        libros.where((l) => l.genero == "No Ficción").toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mi Biblioteca Personal"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            TextField(
              controller: controlador,
              decoration: const InputDecoration(
                labelText: "Título del libro",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            DropdownButton<String>(
              value: generoSeleccionado,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: "Ficción",
                  child: Text("Ficción"),
                ),
                DropdownMenuItem(
                  value: "No Ficción",
                  child: Text("No Ficción"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  generoSeleccionado = value!;
                });
              },
            ),

            ElevatedButton(
              onPressed: agregarLibro,
              child: const Text("Agregar Libro"),
            ),

            const SizedBox(height: 15),

            const Text(
              "📖 Libros de Ficción",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: ficcion.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.menu_book),
                      title: Text(ficcion[index].titulo),
                    ),
                  );
                },
              ),
            ),

            const Text(
              "📚 Libros de No Ficción",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: noFiccion.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.library_books),
                      title: Text(noFiccion[index].titulo),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}