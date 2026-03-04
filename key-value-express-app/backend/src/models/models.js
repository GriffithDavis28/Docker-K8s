const mongoose = require("mongoose");

const keyValueSchema = new mongoose.Schema({
    key: {type: String, required: true, unique: true},
    value: {type: String, required: true},
})


const keyValue = mongoose.model('keyValueModel', keyValueSchema);

module.exports = {
    keyValue,
}