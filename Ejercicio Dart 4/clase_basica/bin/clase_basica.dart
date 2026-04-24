import 'dart:io';

class Producto{
  //Propiedades
  final String nombre;
  final double precio;
  final int stock;

  //Constructor
  Producto({
    required this.nombre,
    required this.precio,
    required this.stock,
  });

  //Funcion para mostrar el producto
  void mostrarProducto(){
    print('--------------------------');
    print('   RESUMEN DEL PRODUCTO   ');
    print('--------------------------');
    print('Nombre: $nombre');
    print('Precio: Q$precio');
    print('Strock: $stock');
    print('--------------------------');
  }
}

// Funcion para leer el nombre del producto
String presentarNombre(){
  while(true){
    stdout.write('Ingrese el nombre del producto: ');
    final entrada = stdin.readLineSync()?.trim() ?? '';
    if(entrada.isEmpty){
      print('Error: no se ha ingresado ningun valor');
    } else {
      return entrada;
    }
  }
}

// funcion para leer el precio del producto
double presentarPrecio(){
  while(true){
    stdout.write('Ingrese el precio del producto: ');
    final entrada = stdin.readLineSync()?.trim() ?? '';
    final valor = double.tryParse(entrada);
    if(valor == null){
      print('Error: ingrese un numero decimal valido.');
    } else if (valor <= 0) {
      print ('Error: el precio debe ser un numero positivo y mayor a 0');
    } else {
      return valor;
    }
  }
}

// funcion para leer el stock del producto
int presentarStock(){
  while(true){
    stdout.write('Ingresar el stock del producto: ');
    final entrada = stdin.readLineSync()?.trim() ?? '';
    final cantidad = int.tryParse(entrada);
    if(cantidad == null){
      print('Error: valor no ingresado');
    } else if (cantidad <= 0){
      print('Error: el stock debe de ser mayor a 0.');
    } else {
      return cantidad;
    }
  }
}

void main(){
  print('==REGISTRO DE PRODUCTO==');

  //declaración y asignación de variables
  final String nombre = presentarNombre();
  final double precio = presentarPrecio();
  final int stock = presentarStock();

  // variable producto que hara que los datos ingresados por el usuario sean los parametrosa del constructor
  final producto = Producto(
    nombre: nombre,
    precio: precio,
    stock: stock,
  );

  print('');
  // mostrar las características del producto
  producto.mostrarProducto();
}