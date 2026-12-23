from flask import Flask, jsonify

app = Flask(__name__)

APP_VERSION = "1.0"

@app.route("/")
def home():
    return jsonify({
        "application": "AWS Blue Green CI/CD",
        "version": APP_VERSION,
        "message": "Welcome to Neha's DevOps Project!"
    })

@app.route("/health")
def health():
    return jsonify({
        "status": "healthy"
    }), 200

@app.route("/version")
def version():
    return jsonify({
        "version": APP_VERSION
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
