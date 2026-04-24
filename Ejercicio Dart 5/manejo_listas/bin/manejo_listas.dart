import 'dart:io';

void main(){
  List<String> frutas = [];

  print('==PROGRAMA DE MANEJO DE LISTAS==');

  //Ingresar la lista inicial de 5 frutas
  for(int i = 1; i <= 5; i++){
    stdout.write('Ingrese el nombre de la $i fruta: ');
    String? entrada = stdin.readLineSync();
    frutas.add(entrada ?? 'Desconocida');
  }

  print('\nLista Original:');
  frutas.forEach((fruta)=>print('-$fruta'));

  //Para añadir una fruta nueva al final
  stdout.write('\nIngrese otra fruta para agregarla al final de la lista: ');
  String? nuevaFruta = stdin.readLineSync();
  frutas.add(nuevaFruta ?? 'Desconocida');

  print('\nLista nueva despues de agregar una nueva fruta:');
  frutas.forEach((fruta)=> print('-$fruta'));

  // Eliminar la segunda fruta de la lista (indice 1)
  String frutaEliminada = frutas.removeAt(1);
  print('\nSe elimino: "$frutaEliminada" (Segunda fruta)');

  // Lista final
  print('\nLista final (${frutas.length} frutas):');
  frutas.forEach((fruta)=> print('- $fruta'));
}