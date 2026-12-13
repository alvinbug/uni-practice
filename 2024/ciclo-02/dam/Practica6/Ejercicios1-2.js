// Ejercicio 1: Objeto carro
const carro = {
  marca: 'Toyota',
  modelo: 'Corolla',
  año: 2020,
  descripcion() {
    return `Marca: ${this.marca}, Modelo: ${this.modelo}, Año: ${this.año}`;
  },
};

console.log(carro.descripcion());

// Ejercicio 2: Objeto estudiantes
const estudiantes = {
  nombre: 'Alvin Rosales',
  edad: 20,
  carrera: 'Tecnico En Desarrollo De Software.',
  calificaciones: [85, 90, 78, 92, 88],

  calcularPromedio() {
    const total = this.calificaciones.reduce((acum, calif) => acum + calif, 0);
    return total / this.calificaciones.length;
  },

  mostrarInfo() {
    return `Nombre: ${this.nombre}, Edad: ${this.edad}, Carrera: ${this.carrera}, 
      Promedio: ${this.calcularPromedio()}`;
  },
};

console.log(estudiantes.mostrarInfo());
