const dotenv = require ('dotenv');
const app = require('./app');

dotenv.config();


const PORT = process.env.PORT;
const HOST = process.env.DB_HOST


app.listen (PORT,HOST,() => {
    
    console.log(`Server is running on http://${HOST}:${PORT}`);
});

// app.listen(port, host, callback)
// Creates an HTTP server and binds it to host + port together (e.g. localhost:3012)
// Once it's ready and listening, the callback runs ONCE and prints the message
// Unlike route callbacks, which run on every request