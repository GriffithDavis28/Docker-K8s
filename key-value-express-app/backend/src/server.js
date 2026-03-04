const express = require("express")
const mongoose = require("mongoose")
const bodyParser = require("body-parser")

const { healthRouter } = require("./routes/health")
const { KeyStoreRouter } = require("./routes/store")

require('dotenv').config({debug: true})

const username = process.env.DB_USER
const password = process.env.DB_PWD
const PORT = process.env.PORT
 
const app = express();
app.use(bodyParser.json());

app.use('/health', healthRouter);
app.use('/store', KeyStoreRouter);

console.log("Attempting to connect to MongoDB....")
mongoose.connect('mongodb://mongodb/keyValueDB', {
    auth: {
        username: username,
        password: password
    },
    connectTimeoutMS: 500
})
  .then(() => {app.listen(PORT, ()=>{
    console.log(`Listening on port:::::${PORT}`)
    })},
  console.log("Connection successful..."))
  .catch(err => console.error(`Connection failed...${err}`))
