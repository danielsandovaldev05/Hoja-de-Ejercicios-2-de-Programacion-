///NOTA: aqui no voy a usar operaciones de entrada (stdin) debido a que la cantidad de numeros ya esta predeterminada en el inciso 
///(del 1 al 20)

void main(){
  print('==BUCLE DE NUMEROS PRIMOS==');
  //Bucle for del 1 al 20
  for(int i = 1; i <= 20; i++){
    if (i % 5 == 0){
      print('$i <- divisible dentro de 5');
    } else {
      print(i);
    }
  }
}