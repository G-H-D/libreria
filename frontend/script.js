let autoresGlobal = [];
let fechaGlobal = [];

function cargarDatosDesdeAPI(params) {
    fetch('http://127.0.0.1:3000/libros/') //Fetch para libros
        .then(response => response.json())
        .then(libros => {
            console.log(libros);
            crearListaLibros(libros); //Una vez recibidos los datos, se llama a la funcion crearListaLibros y le pasa los datos del fetch para crear y mostrar la lista de libros
        })
        .catch(error => {
            console.error('Error al cargar los datos: ', error)
        })
}

function crearListaLibros(listado) { //Funcion que recibe como parametro 'listado'
    let html = '';
    let numLista = 1;

    listado.forEach((libro) => {
        const autor = autoresGlobal.find(a => a.id_autor === libro.id_autor);
        const nombreAutor = autor ? `${autor.nombre} ${autor.apellidos}` : 'desconocido';
        const fechaP = libro.fechaPub || 'desconocido';
        html += `<li id="${libro.id_libro}">${numLista}.- ${libro.titulo} <em>${nombreAutor}</em><em>${fechaP}</em><button type="button" class="eliminarLibro" onclick="eliminarLibro(${libro.id_libro})">Eliminar</button></li>`;
        numLista += 1;
    })
    document.getElementById("lista").innerHTML = html; //Se selecciona el id del index donde se creara la lista y se guarda en html
}

function eliminarLibro(id) {
    fetch(`http://127.0.0.1:3000/libros/${id}`, {
        method: 'DELETE'
    })
        .then(response => {
            if (response.status === 410) {
                console.log('Libro eliminado');
                document.querySelector(`#lista [id='${id}']`).hidden = true;
                cargarDatosDesdeAPI();
            }
        })
        .catch(error => console.log('error', error));
}

//Funcion para agregar libro desde el front
document.getElementById("formLibro").addEventListener("submit", function (e) {
    e.preventDefault(); // evita que recargue la página

    const titulo = document.getElementById("titulo").value;
    const paginas = document.getElementById("paginas").value;
    const id_autor = document.getElementById("id_autor").value;
    const editorial = document.getElementById("editorial").value;
    const fechaPub = document.getElementById("fechaPub").value;

    fetch("http://127.0.0.1:3000/libros", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({
            titulo,
            paginas,
            id_autor,
            editorial,
            fechaPub
        })
    })
        .then(response => response.json())
        .then(data => {
            console.log("Libro creado:", data);

            // Limpiar formulario
            document.getElementById("formLibro").reset();

            // Recargar lista desde la API
            cargarDatosDesdeAPI();
        })
        .catch(error => {
            console.error("Error al crear el libro:", error);
        });
});

//Funcion para mostrar nombre de autor de cada libro
function mostrarAutor() {
    fetch('http://127.0.0.1:3000/autores/') //Fetch para autores
        .then(response => response.json())
        .then(data => {
            console.log(data);
                autoresGlobal = data;
        })
        .catch(error => {
            console.error('Error al cargar los datos: ', error)
        })
};
mostrarAutor(); //Ejecutar esta funcion al inicio del programa para guardar los nombres de los autores en la variable global autoresGlobal