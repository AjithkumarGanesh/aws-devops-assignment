"""Small Flask application for Docker handover practice."""

import os
from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/")
def home():
    return jsonify(
        application="docker-developer-handover",
        message="Application is running",
        environment=os.getenv("APP_ENV", "development"),
    )


@app.get("/health")
def health():
    """Health endpoint used by deployment and container checks."""
    return "OK", 200, {"Content-Type": "text/plain; charset=utf-8"}


if __name__ == "__main__":
    port = int(os.getenv("PORT", "5000"))
    app.run(host="0.0.0.0", port=port)
