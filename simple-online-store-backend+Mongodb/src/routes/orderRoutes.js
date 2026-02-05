const router = require("express").Router();
const ctrl = require("../controllers/orderController");
const auth = require("../middleware/auth");

router.post("/", auth, ctrl.createOrder);
router.get("/my", auth, ctrl.getMyOrders);
router.get("/", auth, ctrl.getAllOrders);
router.put("/:id", auth, ctrl.updateOrderStatus);
router.delete("/:id", auth, ctrl.deleteOrder);

module.exports = router;