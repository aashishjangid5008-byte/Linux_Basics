from flask import Flask, request, jsonify
from flask_cors import CORS
from datetime import datetime, timezone

app = Flask(__name__)
CORS(app)


@app.route("/health", methods=["GET"])
def health():
    return jsonify({"status": "ok", "service": "flask-backend"}), 200


@app.route("/submit", methods=["POST"])
def submit_form():
    data = request.get_json(silent=True) or request.form.to_dict()
    name = (data.get("name") or "").strip()
    email = (data.get("email") or "").strip()
    message = (data.get("message") or "").strip()

    if not name or not email or not message:
        return jsonify({
            "success": False,
            "error": "All fields (name, email, message) are required."
        }), 400

    return jsonify({
        "success": True,
        "message": f"Thank you, {name}! Processed by Flask backend in Kubernetes.",
        "data": {
            "name": name,
            "email": email,
            "message": message,
            "received_at": datetime.now(timezone.utc).isoformat()
        }
    }), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
