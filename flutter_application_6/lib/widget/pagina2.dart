import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class pagina2 extends StatefulWidget {
  final String usuario;
  const pagina2({super.key, required this.usuario});

  @override
  State<StatefulWidget> createState() {
    return clase2();
  }
}

class clase2 extends State<pagina2> {
  final _llave =
      GlobalKey<
        FormState
      >(); // este es el metodo principal para poder empezar a validar
  final TextEditingController nombre = TextEditingController();
  final TextEditingController edad = TextEditingController();
  final TextEditingController telefono = TextEditingController();
  final TextEditingController correo = TextEditingController();

  late String cad; // es para que las dos clases se comuniquen y funcione el cad
  @override
  void initState() {
    super.initState();
    cad =
        "usuario ${widget.usuario}"; //es para concatenar la palabra usuario y muestre en la pagina siguiente
  }

  String? _validarnombre(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un nombre';
    }
    final exp = RegExp(r'^[a-zA-Z\s]+$'); // validacion de letras
    if (!exp.hasMatch(value)) {
      return 'Ingresa solo letras';
    }
    return null;
  }

  String? _validaredad(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe una edad';
    }
    final exp = RegExp(r'^[0-9]+$'); // validacion de numeros
    if (!exp.hasMatch(value)) {
      return 'Ingresa solo numeros';
    }
    return null;
  }

  String? _validartelefono(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un telefono';
    }
    final exp = RegExp(r'^[0-9]+$'); // validacion para telefono
    if (!exp.hasMatch(value)) {}
    if (value.length == 10) {
      return 'Ingresa solo numeros';
    }
    return null;
  }

  String? _validarcorreo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un correo';
    }
    final exp = RegExp(
      r'^[^@]+@[^@]+\.[a-zA-Z]{2,}$',
    ); // validacion para correo
    if (!exp.hasMatch(value)) {
      return 'Ingresa solo numeros y letras';
    }
    return null;
  }

  void validar() {
    if (_llave.currentState?.validate() ?? false) {
      String n = nombre.text;
      int e = int.tryParse(edad.text) ?? 0;
      int t = int.tryParse(telefono.text) ?? 0;
      String c = correo.text;
      print(n); //para imprimir el mensaje
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Datos Incorrectos')));
      // esto es solo para que no este vacio aqui no esta la validacion
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pagina 2'),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Expanded(child: Text(cad, style: TextStyle(fontSize: 24))),
            Expanded(
              flex: 4,
              child: Form(
                key: _llave, // para poder cambiarlos a textformfield
                child: Column(
                  children: [
                    TextFormField(
                      controller: nombre,
                      decoration: const InputDecoration(
                        labelText: 'Nombre',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validarnombre,
                    ),
                    TextFormField(
                      controller: edad,
                      decoration: const InputDecoration(
                        labelText: 'Edad',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validaredad,
                    ),
                    TextFormField(
                      controller: telefono,
                      decoration: const InputDecoration(
                        labelText: 'Telefono',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validartelefono,
                    ),
                    TextFormField(
                      controller: correo,
                      decoration: const InputDecoration(
                        labelText: 'Correo',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validarcorreo,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 10),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: validar,
                    child: Text('Aceptar'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
