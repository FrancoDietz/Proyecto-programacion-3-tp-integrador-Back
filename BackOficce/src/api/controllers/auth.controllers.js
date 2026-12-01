/*===============================
    Controladores autenticacion
===============================*/

// Importo el modelo de usuario
import UserModels from "../models/user.models.js";

// Importo bcrypt
import bcrypt from "bcrypt";


///////////////////////
// Obtener vista login
export const getLoginView = (req, res) => {
    res.render("login", {
        title: "Login usuario",
        about: "Login de usuario admin"
    });
}


///////////////////////
// Obtener usuario admin
export const getAdminUser = async (req, res) => {
    try {

        // Extraemos los datos que vienen en el cuerpo de la peticion POST
        const { email, password } = req.body;

        // Chequeamos que vengan todos los daots
        if (!email || !password) {
            // Renderizo la vista del login.ejs pasandole un string con la clave error
            return res.render("login", {
                title: "Login usuario",
                about: "Login de usuario admin",
                error: "Todos los campos son requeridos"
            });
        }

        // Le pido al modelo de usuario que me proporcione el usuario que tenga el mail recibido
        const [rows] = await UserModels.selectAdminUser(email);        

        // Chequeamos que exista ese usuario
        if (rows.length === 0) {
            return res.render("login", {
                title: "Login usuario",
                about: "Login de usuario admin",
                error: "Credenciales incorrectas"
            })
        }

        // Guardamos el usuario
        const user = rows[0];


        // Voy a comprobar si hasheando el password recibido "messi" o "pocho", este hash coincide con el de la BBDD
        const match = await bcrypt.compare(password, user.password); // Esto retorna true si el password coincide

        if (match) {
            // Guardamos la sesion
            req.session.user = {
                id: user.id,
                name: user.name,
                email: user.email
            }
    
            // Creada la sesion, redirigimos a la vista del dashboard
            res.redirect("/dashboard/principal");

        } else {
            // Si el hash no coincide, devuelvo el login con un error
            return res.render("login", {
                title: "Login usuario",
                about: "Login de usuario admin",
                error: "El password no coincide"
            })
        }



    } catch (error) {
        console.log("Error en el login: ", error);
        res.status(500).json({
            message: "Error interno del servidor"
        });
    }
}


///////////////////////
// Funcionalidad logout
export const destroySession = (req, res) => {

    // 1. Destruye la session
    req.session.destroy((err) => {

        // Si saltara algun error 
        if (err) {
            console.log("Error al destruir la sesion: ", err);

            return res.status(500).json({
                message: "Error al cerrar la sesion"
            });
        }

        // 2. Al terminar de destruir la sesion (exitosamente), redirigimos la login
        res.redirect("/login");

    })
}