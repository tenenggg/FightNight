const mysql = require ('mysql2/promise');
const dotenv = require ('dotenv');

dotenv.config();

const pool = mysql.createPool({
    host:process.env.DB_HOST,
    port:process.env.DB_PORT,
    user:process.env.DB_USER,
    password:process.env.DB_PASSWORD,
    database:process.env.DB_NAME
})





module.exports = {
    
    pool,
};






/*          TEST CONNECTION
        async function testConnection() {

            try{
                const [rows] = await pool.query('SELECT 1');   // mysql2 always return an array of 2 things: [row, fields] and fields describes the columns. The brackets are JavaScript array destructuring, which takes items out by position
                console.log(rows);
                console.log("connection success")

            }

            catch(error){
                console.log(error);
                console.log("somethings off")
            }

            finally{
                await pool.end();            // so u can go back to enter command in terminal
            }
        }

        testConnection();

*/