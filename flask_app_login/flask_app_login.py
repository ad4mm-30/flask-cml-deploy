from flask import Flask

app = Flask(__name__)

@app.route("/")
def login():
    return """
    <html>
      <body>
        <h1>App 2 - Login Service</h1>
        <h2>Heure : <span id="clock"></span></h2>
        <script>
          function updateClock() {
            document.getElementById('clock').textContent = new Date().toLocaleTimeString('fr-BE');
          }
          updateClock();
          setInterval(updateClock, 1000);
        </script>
      </body>
    </html>
    """

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5555)
