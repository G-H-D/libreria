const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: '',
    database: 'libros'
});

db.connect(err => {
    if(err){
        console.log("Error de conexion");
    }else{
        console.log("Conectado a MySQL");
    }
});

app.get('/libros', (req, res) => { //Esta funcion la llama Express cuando llega una peticion HTTP GET a /libros, similar a un listener
    db.query('SELECT * FROM libros', (err, datos) => { //Base de datos
        if(err){
            res.send(err);
        }else{
            res.json(datos); //Salida
        }
    });
});

//Seleccionar libro por id
app.get("/libros/:id", (req, res) => {
    const sqlquery = 'SELECT id_libro, titulo FROM libros WHERE id_libro = ?';
    db.query(sqlquery, [req.params.id], (error, respuesta) => {
        if(error){
           res.status(500).send(error); 
        }
        if(respuesta.lenght === 0){
           return res.status(404).json({mensaje: 'Libro no encontrado'});
        }else{
           return res.json(respuesta);
        }
    });
    console.log(req.params.id, sqlquery);
});


app.listen(3000, () => {
    console.log("Servidor activo \nFront:http://127.0.0.1:5500/frontend/index.html\nBack:http://localhost:3000/libros");
});

//Eliminar libro mediante ID obtenido de la lista creada en html
app.delete("/libros/:id_libro", (req, res) => {
    const sqlquery = 'DELETE FROM libros WHERE (id_libro = ?)';
    const {id_libro} = req.params

    db.query(sqlquery, [id_libro], (error, results) => {
        if(error){
            return res.status(500).json({mensaje: 'No se pudo eliminar el libro'});
        }
        res.status(410).json({mensaje: 'Libro eliminado correctamente'});
    })
});

app.post("/libros", (req, res) => {
    const consulta_q = "INSERT INTO libros (titulo, paginas, id_autor, editorial, fechaPub) VALUES (?, ?, ?, ?, ?);"
    const { titulo, paginas, id_autor, editorial, fechaPub } = req.body;

    db.query(consulta_q, [titulo, paginas, id_autor, editorial, fechaPub], (error, results) => {
        if(error){
            return res.status(500).json({ mensaje: 'No se pudo crear el libro' });
        }
        let nuevoLibro = {
            id: results.insertId, 
            titulo, 
            id_autor,
            editorial,
            fechaPub
        }
        res.status(201).json({ mensaje: 'Libro creado', data: nuevoLibro })
    })
})


app.get('/autores', (req, res) => { //Esta funcion la llama Express cuando llega una peticion HTTP GET a /libros, similar a un listener
    db.query('SELECT * FROM autores', (err, datos) => { //Base de datos
        if(err){
            console.error(err);
            res.send(err);
        }else{
            console.log(datos);
            res.json(datos); //Salida
        }
    });
});
