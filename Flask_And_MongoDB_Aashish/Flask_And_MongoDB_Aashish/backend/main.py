from flask import *
import json
from dotenv import load_dotenv
import os
import pymongo


load_dotenv()
MONGO_URI = os.getenv("MONGO_URL")
client = pymongo.MongoClient(MONGO_URI)

db = client.test

collection = db['test-collection']

app = Flask(__name__)


@app.route("/")
def home():
          return render_template('index.html')

#form data saving
@app.route("/submit", methods=["POST"])
def submit():
          name = request.form.get("name")
          age = request.form.get("age")
          email = request.form.get("email")

          if not name or not email or not age:
                    return render_template(
                              "index.html",
                              error = "Please fill in all the fields."
                    )
          try:
                    collection.insert_one({
                              "name": name,
                              "age": age,
                              "email": email
                    })
                    return redirect(url_for("success"))
          except Exception:
                    app.logger.exception("Form submission failed")
                    return render_template(
                              "index.html",
                              error = "Failed to save data. Please try again."
                    )

#Success page
@app.route("/success")
def success():
          return render_template("success.html")


#api 
@app.route("/api")
def data():
          with open("data.json", "r") as file:
                    data = json.load(file)
          return jsonify(data)

if __name__ == '__main__':
          app.run(debug=True)