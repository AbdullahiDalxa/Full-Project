const express = require("express");
const cors = require("cors");
const auth = require("./middleware/auth");
const path = require("path");

const app = express();

app.use(cors());
app.use(express.json());
app.use("/uploads", express.static(path.join(__dirname,"..", "uploads")));

// Routes
app.use("/api/auth", require("./routes/authRoutes"));
app.use("/api/products", require("./routes/productRoutes"));
app.use("/api/orders", require("./routes/orderRoutes"));

app.get("/", (req, res) => {
  res.json({ message: "API running" });
});

app.get("/api/protected", auth, (req, res) => {
  res.json({
    message: "Authorized OK",
    user: req.user
  });
});

module.exports = app;