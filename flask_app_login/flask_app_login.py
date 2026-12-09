from flask import Flask
app = Flask(__name__)

@app.route("/")
def login():
    return "<h1>App 2 - Login Service</h1>"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5555)
