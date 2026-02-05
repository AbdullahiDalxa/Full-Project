const express = require("express");
const router = express.Router();
const productController = require("../controllers/productController");
const upload = require("../middleware/upload");
const auth = require("../middleware/auth"); // Hubi in file-kan uu jiro si req.user u shaqeeyo

// CREATE Product (POST)
// Waxaan isticmaalnaa auth (si loo helo user id) iyo upload (si loo helo sawirka)
router.post("/", auth, upload.single("image"), productController.createProduct);

// GET All Products
router.get("/", productController.getProducts);

// GET Single Product
router.get("/:id", productController.getOneProduct);

// UPDATE Product (PUT)
router.put("/:id", auth, upload.single("image"), productController.updateProduct);

// DELETE Product
router.delete("/:id", auth, productController.deleteProduct);

module.exports = router;