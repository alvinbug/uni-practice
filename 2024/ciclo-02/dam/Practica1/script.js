console.log('Bienvenido al nuevo mundo');

// var, let, const

//Declaracion de variables con var
var nombre = 'Alvin';
var nombre = 'Ezequiel';
console.log(nombre);

function mifuncion() {
  var apellido = 'Rosales';
  console.log(apellido);
}

mifuncion();

//Declaracion con let
let numero = 10;
console.log(numero);
numero = 1;
console.log(numero);

if (true) {
  let numero = 5;
  if (true) {
    let numero = 4;
  }
}
console.log(numero);

//Declaracion con const
const animal = 'Ratilla';

if (true) {
  const animal = 'perro';
}

let boton = document.getElementById('boton');

boton.addEventListener('click', () => {
  alert('Hola bienvenido');
});

// if (confirm("Desea eliminar el archivo?")){
//     alert("Se elimino el archivo")
// }

let mensaje = prompt('escribe un mensaje, please');
console.log(mensaje);
