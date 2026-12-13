import mysql from 'mysql2'

const settings = {
    host: 'localhost',
    user: 'root',
    password: 'witty',
    database: 'dbblog'
}

export const getConnection = async () =>{
    try {
        const pool = await mysql.createConnection(settings)
        console.log('Connection success')
        return pool
    } catch (error) {
        console.log('Connection error', error)
        
    }
}