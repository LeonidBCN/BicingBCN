const mysql = require("mysql2/promise");

const coneccion = mysql.createPool({
  host: "localhost",
  user: "root",
  password: "", 
  database: "l-f_bicingbcn"
});
async function coneccionMySQL() {
  try {
    const connection = await pool.getConnection();
    console.log("Coneccion correcta");
    connection.release(); // звільняємо підключення
  } catch (error) {
    console.log("Coneccion con MySQL fallada", error);
  }
}
coneccionMySQL();
module.exports = coneccion;