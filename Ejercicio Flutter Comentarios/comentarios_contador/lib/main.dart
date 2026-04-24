// Importa el paquete que contiene el material de los widgets para la app
import 'package:flutter/material.dart';

// Punto de entrada de la app; runApp lanza el widget raíz MaterialApp con MiContador como pantalla principal
void main() => runApp(MaterialApp(home: MiContador()));

// Define un widget con estado (StatefulWidget: cambiara el estado segun la interaccion del usuario), necesario porque el contador va a cambiar
class MiContador extends StatefulWidget{
  @override
  _MiContadorState createState() => _MiContadorState(); // Crea y vincula el objeto de estado (_MiContadorState) a este widget
}

// Clase de estado asociada a MiContador; aquí vive la lógica y los datos que cambian
class _MiContadorState extends State<MiContador>{
  int contador = 0; // Variable entera que almacena el número de clics; inicia en 0
  // Método que se llama cuando el usuario presione el botón para aumentar el contador
  void incrementar(){
    // setState notifica a Flutter que hubo un cambio y que debe redibujar el widget
    setState((){
      contador++; // incrementa el contador: contador = contador + 1
    });
  }

  @override
  Widget build(BuildContext context){ // Método que construye la interfaz visual; se ejecuta al inicio y cada vez que setState es llamado
    return Scaffold( // Estructura base de la pantalla (barra, cuerpo, botón flotante)
      appBar: AppBar(title: Text("Mi Primera App")),
    body: Center( // Centra su contenido en la pantalla
    // Muestra el texto con el valor actual del contador; $contador inyecta el valor de la variable
      child: Text("Clicks: $contador", style: TextStyle(fontSize: 30)),
    ),
  
    // Botón flotante circular en la esquina inferior derecha
    // Al presionarlo llama a incrementar(); el ícono es un signo "+"
    floatingActionButton: FloatingActionButton(onPressed: incrementar, child: Icon(Icons.add)),);
  }
}