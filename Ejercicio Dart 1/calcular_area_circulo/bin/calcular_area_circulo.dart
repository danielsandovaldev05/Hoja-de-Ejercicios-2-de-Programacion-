import 'dart:io';
import 'dart:math';

void main(){

  // Constante pi y variable radio
  const double PI = 3.14159;
  double? radio;

  //Solicitarle al usuario el numero
  while(radio == null){
  print('==CALCULO DE AREA DE UN CIRCULO==');
  stdout.write('Ingrese el valor del radio: ');
  String? entrada = stdin.readLineSync();

  if(entrada == null || entrada.trim().isEmpty){
    print('Error: no se ingreso ningun valor porque esta vacio.\n');
    continue;
  }

  // verifica que el numero sea valido
  radio = double.tryParse(entrada);
  if(radio == null){
    print ('Error: "$entrada" no es un numero valido\n');
    continue;
  }

  //radio positivo
  if(radio <= 0){
    print('Error: el radio debe ser mayor a 0\n');
    radio = null;
  }
  }

  //Calculo de area
  double area = PI * pow(radio, 2);

  //mostrar resultados
  print ('Radio: $radio');
  print ('PI: $PI');
  print ('Area: ${area.toStringAsFixed(4)}');

}