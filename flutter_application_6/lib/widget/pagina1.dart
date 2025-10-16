import 'package:flutter/material.dart';
import 'package:flutter_application_6/widget/pagina2.dart';

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Principal> {
  final TextEditingController usuario = TextEditingController();
  final TextEditingController password = TextEditingController();
  void validar() {
    String u = usuario.text;
    String p = password.text;
    if (u.isNotEmpty || p.isNotEmpty) {
      if (u == 'sofia' && p == '12345') {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => pagina2(usuario: u)),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error usuario incorrecto')));
      }
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error datos vacios')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Practica 6'), backgroundColor: Colors.purple),
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            elevation: 10,
            shadowColor: const Color.fromARGB(255, 220, 169, 228),
            margin: EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage('assets/usuario.jpg'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: usuario,
                    decoration: const InputDecoration(
                      labelText: 'usuario',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: password,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Contraseña',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: validar,
                      child: Text('Aceptar'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
