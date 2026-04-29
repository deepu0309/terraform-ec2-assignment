#!/bin/bash
apt update -y
apt install -y python3-pip nodejs npm

# Flask
cat <<EOF > /home/ubuntu/app.py
from flask import Flask
app = Flask(__name__)

@app.route('/')
def home():
    return "Flask Running"

app.run(host='0.0.0.0', port=5000)
EOF

pip3 install flask
nohup python3 /home/ubuntu/app.py > flask.log 2>&1 &

# Express
cat <<EOF > /home/ubuntu/server.js
const express = require('express');
const app = express();

app.get('/', (req,res)=>{
    res.send("Express Running");
});

app.listen(3000);
EOF

cd /home/ubuntu
npm init -y
npm install express
nohup node server.js > node.log 2>&1 &
