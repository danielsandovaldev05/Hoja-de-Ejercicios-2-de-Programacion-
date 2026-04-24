import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Punto de entrada de la aplicacion
void main() {
  runApp(const MyApp());
}

// Widget raiz de la aplicacion, define el tema y la pantalla inicial
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Forms',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

// Widget con estado que representa la pantalla principal con el formulario
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Clave global para identificar y validar el formulario
  final _formKey = GlobalKey<FormState>();

  // Controladores para capturar y gestionar el texto de cada campo
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _calleAddressController = TextEditingController();
  final _ciudadController = TextEditingController();

  // Libera los controladores de memoria cuando el widget es destruido
  @override
  void dispose() {
    _nombreController.dispose();
    _emailController.dispose();
    _telefonoController.dispose();
    _calleAddressController.dispose();
    _ciudadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Flutter Forms'),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          // Formulario principal con su clave de validación
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Campo: Nombre
                TextFormField(
                  controller: _nombreController,
                  keyboardType: TextInputType.name,
                  decoration: inputDecoration(
                      prefixIcon: Icon(Icons.account_box_outlined),
                      hintText: 'Daniel',
                      labelText: 'Nombre'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, complete este campo';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),

                // Campo: Correo electrónico
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: inputDecoration(
                      prefixIcon: Icon(Icons.email_outlined),
                      hintText: 'danielsan123@gmail.com',
                      labelText: 'Correo Electrónico'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, complete este campo';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),

                // Campo: Teléfono (solo permite dígitos mediante FilteringTextInputFormatter)
                TextFormField(
                  controller: _telefonoController,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  keyboardType: TextInputType.number,
                  decoration: inputDecoration(
                      prefixIcon: Icon(Icons.phone_android_outlined),
                      hintText: '1234678',
                      labelText: 'Número de teléfono'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, complete este campo';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),

                // Campo: Dirección de calle
                TextFormField(
                  controller: _calleAddressController,
                  keyboardType: TextInputType.streetAddress,
                  decoration: inputDecoration(
                      prefixIcon: Icon(Icons.streetview_outlined),
                      hintText: '1ra Avenida 3-77 Zona 1',
                      labelText: 'Dirección de calle'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, complete este campo';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),

                // Campo: Ciudad
                TextFormField(
                  controller: _ciudadController,
                  keyboardType: TextInputType.text,
                  decoration: inputDecoration(
                      prefixIcon: Icon(Icons.location_city_outlined),
                      hintText: 'Escuintla',
                      labelText: 'Ciudad'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, complete este campo';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Botón de envio que valida el formulario y muestra confirmacion al usuario
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: Size.fromHeight(50)),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text(
                                'Hola ${_nombreController.text}\nSus datos han sido enviados y se ha enviado un correo electrónico a ${_emailController.text}.')));
                      } else {
                        // El formulario contiene errores de validación
                      }
                    },
                    child: Text('Entregar'))
              ],
            ),
          ),
        ));
  }

  // Metodo auxiliar que genera un InputDecoration reutilizable para todos los campos
  InputDecoration inputDecoration({
    InputBorder? enabledBorder,
    InputBorder? border,
    Color? fillColor,
    bool? filled,
    Widget? prefixIcon,
    String? hintText,
    String? labelText,
  }) =>
      InputDecoration(
          enabledBorder: enabledBorder ??
              OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blueGrey, width: 2.0)),
          border: border ?? OutlineInputBorder(borderSide: BorderSide()),
          fillColor: fillColor ?? Colors.white,
          filled: filled ?? true,
          prefixIcon: prefixIcon,
          hintText: hintText,
          labelText: labelText);
}