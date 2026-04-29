#!/bin/bash
apt update -y
apt install -y curl

# Install Node 18
curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt install -y nodejs

cat <<EOF > /home/ubuntu/server.js
const express = require('express');
const app = express();

app.use(express.urlencoded({ extended: true }));

app.get('/', (req, res) => {
    res.send(`
        <h2>Express Form</h2>
        <form action="/submit" method="POST">
            Name: <input type="text" name="name"><br><br>
            Message: <input type="text" name="message"><br><br>
            <button type="submit">Submit</button>
        </form>
    `);
});

app.post('/submit', (req, res) => {
    const { name, message } = req.body;
    res.send(\`Express says: Hello \${name}, you said: \${message}\`);
});

app.listen(3000, () => console.log("Server running"));
EOF

cd /home/ubuntu
npm init -y
npm install express
nohup node server.js > node.log 2>&1 &
