import 'dart:io';

void main(){

  int? numero;

  while(numero == null){
  // Solicitar numero
  print('==NUMERO PAR O IMPAR==');
  stdout.write('Ingrese el numero que desea evaluar para ver si es par o impar: ');
  String? entrada = stdin.readLineSync();

  // Verificar que no sea null ni este vacio
  if(entrada == null || entrada.trim().isEmpty){
    print('Error: no se ingreso ningun numero');
    continue;
  }

  // Convertir a entero y si falla, no es valido
  numero = int.tryParse(entrada);
  if(numero == null){
    print ('Error: "$entrada" no es un numero entero.');
    continue;
  }
  }

  //Evaluar si es par o impar
  if(numero % 2 == 0){
    print('El numero "$numero" es par.');
  } else {
    print('El numero "$numero" es un numero impar');
  }
  

}