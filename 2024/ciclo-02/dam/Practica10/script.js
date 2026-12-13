let numeros = [];

function agregarNumero() {
    let num = parseFloat(document.getElementById("numero").value);
    if (!isNaN(num)) {
        numeros.push(num);
        mostrarTabla();
    }
}

function mostrarTabla() {
    let media = calcularMedia(numeros);
    let mediana = calcularMediana(numeros);
    let moda = calcularModa(numeros);
    let varianza = calcularVarianza(numeros, media);
    let desviacion = Math.sqrt(varianza);

    let tabla = document.getElementById("tabla-datos");
    tabla.innerHTML = "";

    numeros.forEach(num => {
        let fila = `<tr>
            <td>${num}</td>
            <td>${media.toFixed(2)}</td>
            <td>${mediana.toFixed(2)}</td>
            <td>${moda}</td>
            <td>${varianza.toFixed(2)}</td>
            <td>${desviacion.toFixed(2)}</td>
        </tr>`;
        tabla.innerHTML += fila;
    });
}

function calcularMedia(arr) {
    let suma = arr.reduce((a, b) => a + b, 0);
    return suma / arr.length;
}

function calcularMediana(arr) {
    let sorted = arr.slice().sort((a, b) => a - b);
    let mitad = Math.floor(sorted.length / 2);
    return sorted.length % 2 === 0 ? (sorted[mitad - 1] + sorted[mitad]) / 2 : sorted[mitad];
}

function calcularModa(arr) {
    let frecuencia = {};
    arr.forEach(num => frecuencia[num] = (frecuencia[num] || 0) + 1);
    let maxFrecuencia = Math.max(...Object.values(frecuencia));
    let modas = Object.keys(frecuencia).filter(num => frecuencia[num] === maxFrecuencia);
    return modas.length === arr.length ? "No hay moda" : modas.join(", ");
}

function calcularVarianza(arr, media) {
    return arr.reduce((acum, num) => acum + Math.pow(num - media, 2), 0) / arr.length;
}
