/*============================
    Controladores usuario
============================*/

import bcrypt from "bcrypt"; // Bcrypt 1. Instalado npm i bcrypt, lo importamos
import UserModels from "../models/user.models.js";


export const createNewUser = async (req, res) => {

    try {

        /* 
        1. Recibimos la info mandada desde el  <form id="createUserForm" method="POST" action="/api/users/">

        2. Gracias al middleware 
        app.use(express.urlencoded({extended: true}));

        Transformamos este formato de informacion en objetos JavaScript*/

        // 3. Hacemos el destructuring de este objeto JavaScript
        const { name, email, password } = req.body; // Recibo el password

        // Bcrypt 2. Voy a hashear el password recibido
        const saltRounds = 10; // Cuantas veces aleatoriza el password
        const hashedPassword = await bcrypt.hash(password, saltRounds); // Ahora el password recibido lo hasheamos y pasa de ser messi a $2b$10$YJq4GQFqRFVPvos4PgYDMuHR1VUlrxOafImYb98fnY3... (etc)

        const [result] = await UserModels.insertNewUser(name, email, hashedPassword);
        //const [result] = await UserModels.insertNewUser(name, email, password);

        console.log(result);

        res.render("post", {
            title: "Crear",
            about: "Crear producto o usuario",
            message: "Usuario creado exitosamente"
        });

    } catch(error) {
        console.log("Error creando usuario: ", error);

        res.status(500).json({
            message: "Error interno al crear usuario"
        });
    }
}