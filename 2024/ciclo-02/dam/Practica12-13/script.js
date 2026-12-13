const contentFiles = document.querySelector("#fila-content");
const templateFiles = document.querySelector("#filas-template");

const contentDetalles = document.querySelector("#detalles-content");
const templateDetalles = document.querySelector("#detalles-template");

const btnGuardar = document.querySelector("#btnGuardar");
const btnCancelar = document.querySelector("#btnCancelar");
const txtNombre = document.querySelector("#txtNombre");
const txtCantidad = document.querySelector("#txtCantidad");
const txtPrecio = document.querySelector("#txtPrecio");
const fragment = document.createDocumentFragment();

//Array para almacenar los productos
let productos = [];

//evento para guardar los productos
btnGuardar.addEventListener('click', () =>{
    // Validaciones
    const nombre = txtNombre.value.trim();
    const cantidad = txtCantidad.value.trim();
    const precio = txtPrecio.value.trim();

    // Mensaje de error
    let errores = [];

    // Validar nombre
    if (!nombre) {
        errores.push("El nombre no puede estar vacío.");
    }

    // Validar cantidad
    if (!/^\d+$/.test(cantidad)) {
        errores.push("La cantidad debe ser un número entero positivo.");
    }

    // Validar precio
    if (!/^\d+(\.\d+)?$/.test(precio) || parseFloat(precio) <= 0) {
        errores.push("El precio debe ser un número positivo.");
    }

    // Mostrar errores
    if (errores.length > 0) {
        alert(errores.join("\n"));
        return;
    }

    //si no hay errores, agregar el producto al array
    productos.push({
        id: productos.length + 1,
        name: txtNombre.value,
        stock: txtCantidad.value,
        price: txtPrecio.value
    })
    filasTabla();
    mostrarDetalles();
    vaciarControles();
});

btnCancelar.addEventListener('click', () => {
    vaciarControles();
});

function filasTabla() {
    contentFiles.textContent = ''

    //recorremos la lista de  productos
    productos.forEach(item => {
        //clonamos la estructura de los nodos
        const clone = templateFiles.content.cloneNode(true)
        clone.querySelector('.id').textContent = item.id
        clone.querySelector('.name').textContent = item.name
        clone.querySelector('.stock').textContent = item.stock
        clone.querySelector('.price').textContent = `$ ${item.price}`
        clone.querySelector('.btn-remover').dataset.id=item.id

        //agregamos el clon a nuestro fragmento
        fragment.appendChild(clone);
    })
    //agregamos el fragmento al contenedor principal
    contentFiles.appendChild(fragment)
    agregarEventoRemoverProducto()
}


function mostrarDetalles() {
    contentDetalles.textContent = ''

    productos.forEach(item => {
        const clone = templateDetalles.content.cloneNode(true);
        clone.querySelector('#producto').textContent = item.name;
        clone.querySelector('#sumatoria').textContent = `$ ${(parseInt(item.stock) * parseFloat(item.price))}`;

        fragment.appendChild(clone);
    })
    contentDetalles.appendChild(fragment);
}

//evento para remover el producto
function agregarEventoRemoverProducto() {
    const buttons = document.querySelectorAll('.btn-remover');

    buttons.forEach(btn => {
        btn.addEventListener('click', (e) => {
            let id = btn.dataset.id;
            removerProducto(id);
            filasTabla();
            mostrarDetalles();
        })
    })
}

//remover producto del array
function removerProducto(id) {
    productos = productos.filter(
        pro => parseInt(pro.id) !== parseInt(id)
    );
}

///vaciar los controles del modal
function vaciarControles() {
    txtNombre.value = ''
    txtCantidad.value = ''
    txtPrecio.value = ''
}

//mostrar el resultado
filasTabla();
mostrarDetalles();