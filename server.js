const express = require('express')
const app = express()

const PORT = 3000

// Main Page Route
app.get('/', (req, res) => {
    res.send(`
        <h1>Maachao Gateway</h1>
        <h2>Assessment Successfully Completed</h2>
        <p>By Aditya Sirsam</p>
    `)
})

// API Route
app.get('/api/status', (req, res) => {
    res.json({
        status: "secure",
        message: "Maachao Gateway Active"
    })
})

app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`)
})
