const mysql = require('mysql2');

const conexao = mysql.createConnection({

    host: 'mysql',

    user: 'root',

    password: '123456',

    database: 'escola'

});

module.exports = conexao;