#!/bin/bash
apt update -y
apt install -y python3-pip

cat <<EOF > /home/ubuntu/app.py
from flask import Flask, request

app = Flask(__name__)

@app.route('/')
def form():
    return """
    <h2>Flask Form</h2>
    <form action="/submit" method="post">
        Name: <input type="text" name="name"><br><br>
        Message: <input type="text" name="message"><br><br>
        <button type="submit">Submit</button>
    </form>
    """

@app.route('/submit', methods=['POST'])
def submit():
    name = request.form.get("name")
    message = request.form.get("message")
    return f"Flask says: Hello {name}, you said: {message}"

app.run(host='0.0.0.0', port=5000)
EOF

pip3 install flask
nohup python3 /home/ubuntu/app.py > flask.log 2>&1 &
