const express = require ('express');
const { notFound, errorHandler } = require('./middleware/errorHandler');



const app = express()



app.use (express.json());




app.get('/health', (req, res) => {           // http:localhost:PORT/health to see if its good, HTTP GET request
    res.json({"status":"ok"});    
});














app.use(notFound);
app.use(errorHandler);












module.exports = app;




