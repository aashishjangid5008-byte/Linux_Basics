const express = require("express");
const path = require("path");

const app = express();
const PORT = process.env.PORT || 3000;
const BACKEND_URL = process.env.BACKEND_URL || "http://flask-backend-service:5000";

app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(express.static(path.join(__dirname, "public")));

app.post("/submit", async (req, res) => {
  try {
    const response = await fetch(`${BACKEND_URL}/submit`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(req.body),
    });
    const data = await response.json();
    return res.status(response.status).json(data);
  } catch (error) {
    console.error("Error forwarding to Flask backend:", error.message);
    return res.status(502).json({
      success: false,
      error: "Unable to reach the Flask backend service.",
    });
  }
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`Express frontend running on http://0.0.0.0:${PORT}`);
  console.log(`Forwarding submissions to ${BACKEND_URL}/submit`);
});
