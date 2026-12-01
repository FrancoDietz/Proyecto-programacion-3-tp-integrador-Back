/*============================
    Modelos de usuario
============================*/

// Importamos la conexion creada en /src/api/database
import connection from "../database/db.js";

// Crear usuario
const insertNewUser = (name, email, password) => {
    const sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";

    return connection.query(sql, [name, email, password]);
}


// Obtener usuario admin
const selectAdminUser = (email) => {
    const sql = "SELECT * FROM users where email = ?";
    return connection.query(sql, [email]);
}


export default {
    insertNewUser,
    selectAdminUser
}