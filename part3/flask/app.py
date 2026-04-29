from flask import Flask, request
app = Flask(__name__)

@app.route('/')
def home():
    return "Flask from ECS"

app.run(host='0.0.0.0', port=5000)

