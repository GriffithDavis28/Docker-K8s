const express = require("express")
const {keyValue} = require("../models/models")

const KeyStoreRouter = express.Router();
 
KeyStoreRouter.get('/', async (req, res) => {

    try{
        const allKeys = await keyValue.find();

        return res.status(200).json({data: allKeys})
    } catch (err){
        return res.status(500).send({message : `Error: ${err.message}` })
    }
})

KeyStoreRouter.get('/:key', async (req, res) => {

    const { key } = req.params;

    try{
        const existingKey = await keyValue.findOne({key});
        
        if (!existingKey){
            return res.status(400).send("Key does not exist...")
        }

        return res.status(200).json({data: existingKey})
    } catch (err){
        return res.status(500).send({message : `Error: ${err.message}` })
    }
})

KeyStoreRouter.post('/', async (req, res) => {
    console.log("Post endpoint has been hit.......")
    const { key, value } = req.body;
    try{
        const existingKey = await keyValue.findOne({key});

        if (existingKey){
            return res.status(400).json({error: "Key already exists..."})
        }

        const newKeyValue = new keyValue({key, value});

        await newKeyValue.save({key: key, value: value});

        return res.status(200).send("New Key created and added successfully....")
    } catch (err){
        return res.status(500).send({message : err })
    }
})

KeyStoreRouter.put('/:key', async (req, res) => {
    
    const oldKey = req.params.key;
    const { key, value } = req.body;
    
    const updateFields = {};
    if (key !== undefined) updateFields.key = key;
    if (value !== undefined) updateFields.value = value;


    if (Object.keys(updateFields).length === 0) {
        return res.status(400).json({ message: "Nothing to update" });
    }


    try{
        const existingKey = await keyValue.findOneAndUpdate(
            {key: oldKey},
            {$set: updateFields},
            {new: true}
        );

        if (!existingKey){
            return res.status(500).json({message: "Key does not exist..."})
        }
        
        return res.status(200).json({message: "Updated..."})

    } catch (err){
        return res.status(500).send({message : err })
    }
})

KeyStoreRouter.delete('/:key', (req, res) => {
    try{
        if (existingKey){
            return res.status(400).json({err: "Key does not exist..."})
        }
    } catch (err){
        return res.status(500).send({message : err })
    }
    return res.status(200).send("delete store ep was hit...")
})

module.exports = {
    KeyStoreRouter,
}