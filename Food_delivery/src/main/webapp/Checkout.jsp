<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Cart"%>

<%
    Cart cart = (Cart) session.getAttribute("cart");
    if (cart == null || cart.getItems().isEmpty()) {
        response.sendRedirect("Cart.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout | ಸ್ವಾದಿಷ್ಟ</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        * { box-sizing: border-box; font-family: "Poppins", sans-serif; }

        body {
            margin: 0;
            min-height: 100vh;
            background: url('https://images.pexels.com/photos/1640774/pexels-photo-1640774.jpeg') center/cover fixed no-repeat;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Dark overlay */
        .overlay {
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.45);
            z-index: -1;
        }

        /* Glassy card */
        .checkout-card {
            background: rgba(255,255,255,0.95);
            border-radius: 30px;
            padding: 36px;
            width: 100%;
            max-width: 500px;
            box-shadow: 0 28px 60px rgba(0,0,0,0.25);
            border: 1px solid rgba(255,255,255,0.6);
        }

        .checkout-card h1 {
            text-align: center;
            font-weight: 800;
            margin-bottom: 30px;
        }

        textarea, select {
            border-radius: 12px;
            padding: 12px;
            border: 1px solid #dcdffd;
            width: 100%;
            margin-top: 5px;
        }

        .btn-place {
            width: 100%;
            margin-top: 25px;
            background: linear-gradient(135deg,#39d98a,#16b45d);
            border: none;
            padding: 14px;
            font-size: 18px;
            font-weight: 700;
            color: #fff;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(57,217,138,.35);
            transition: all 0.25s;
        }

        .btn-place:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(57,217,138,.45);
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #fff;
            text-decoration: none;
            font-weight: 500;
        }

        .back-link:hover { text-decoration: underline; color: #eee; }

        label { font-weight: 600; }
    </style>
</head>
<body>

<div class="overlay"></div>

<div class="checkout-card">
    <h1>🧾 Checkout</h1>
    <form action="CheckoutServlet" method="post">
        <div class="mb-3">
            <label class="form-label">Delivery Address:</label>
            <textarea name="address" rows="3" placeholder="Enter your full address" required></textarea>
        </div>
        <div class="mb-3">
            <label class="form-label">Payment Method:</label>
            <select name="paymentMethod" required>
                <option value="" disabled selected>Select Payment Method</option>
                <option value="Cash on Delivery">Cash on Delivery</option>
                <option value="UPI">UPI</option>
                <option value="Card">Credit/Debit Card</option>
            </select>
        </div>

        <button type="submit" class="btn-place">Place Order ✔</button>
    </form>
    <a href="Cart.jsp" class="back-link">← Back to Cart</a>
</div>

</body>
</html>
