from flask import Flask, jsonify, render_template

app = Flask(__name__)

@app.route("/")
def home():
    return render_template("index.html")

@app.route("/health")
def health():
    return jsonify({
        "status":"healthy",
        "application": "Company Infrastructure"
    }), 200

if __name__ == "__main__":
   app.run()

