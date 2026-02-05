const Product = require("../models/Product");

exports.createProduct = async (req, res) => {
  try {
    // 1. Diyaarinta xogta caadiga ah
    const productData = {
      name: req.body.name,
      price: req.body.price,
      stock: req.body.stock,
      description: req.body.description,
      createdBy: req.user.id // Hubi in auth middleware uu kan bixinayo
    };

    // 2. Haddii sawir uu jiro (via Multer), ku dar path-kiisa
    if (req.file) {
      productData.image = "/uploads/" + req.file.filename;
    }

    // 3. Keydi xogta
    const product = await Product.create(productData);

    res.status(201).json(product);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.getProducts = async (req, res) => {
  try {
    const products = await Product.find().sort({ createdAt: -1 });
    res.json(products);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.getOneProduct = async (req, res) => {
  try {
    const product = await Product.findById(req.params.id);
    if (!product) return res.status(404).json({ message: "Product not found" });
    res.json(product);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.updateProduct = async (req, res) => {
  try {
    let updateData = { ...req.body };

    // Haddii update-ka lagu daro sawir cusub
    if (req.file) {
      if (req.file) {
      // Sidan ayaa u fiican Flutter iyo Frontend-ka kaleba
      const protocol = req.protocol; // http
      const host = req.get("host");  // localhost:5000
      productData.image = `${protocol}://${host}/uploads/${req.file.filename}`;
    }
    }

    const product = await Product.findByIdAndUpdate(
      req.params.id,
      updateData,
      { new: true }
    );
    res.json(product);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.deleteProduct = async (req, res) => {
  try {
    await Product.findByIdAndDelete(req.params.id);
    res.json({ message: "Product deleted successfully" });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};