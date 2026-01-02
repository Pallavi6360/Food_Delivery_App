<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Cart | ಸ್ವಾದಿಷ್ಟ</title>
<style>
*{
  box-sizing:border-box;
  font-family:"Poppins",sans-serif;
}

body{
  margin:0;
  min-height:100vh;
  background:linear-gradient(135deg,#ff7e5f,#feb47b);
  display:flex;
  justify-content:center;
  align-items:center;
}

.overlay{
  position:fixed;
  inset:0;
  backdrop-filter:blur(6px);
  background:rgba(0,0,0,0.25);
  z-index:-1;
}

/* Card container */
.cart-wrapper{
  width:92%;
  max-width:920px;
  background:rgba(255,255,255,0.95);
  border-radius:32px;
  padding:38px;
  box-shadow:0 28px 60px rgba(0,0,0,.25);
  border:1px solid rgba(255,255,255,0.6);
  animation:fadeIn .4s ease;
}

@keyframes fadeIn{
  from{opacity:0; transform:translateY(10px);}
  to{opacity:1; transform:translateY(0);}
}

.cart-title{
  text-align:center;
  font-size:32px;
  font-weight:800;
  margin-bottom:28px;
  letter-spacing:.3px;
}

/* Cart item box */
.cart-item{
  background:linear-gradient(145deg,#ffffff,#f3f6ff);
  border-radius:26px;
  padding:18px 22px;
  display:flex;
  justify-content:space-between;
  align-items:center;
  margin-bottom:16px;
  border:1px solid #eceefe;
  transition:.25s;
}

.cart-item:hover{
  transform:translateY(-2px);
  box-shadow:0 14px 28px rgba(0,0,0,.08);
}

.item-name{
  font-size:18px;
  font-weight:700;
}

.item-price{
  font-size:14px;
  color:#777;
}

/* Quantity controls */
.qty-controls{
  display:flex;
  align-items:center;
  gap:14px;
}

.qty-btn{
  width:40px;
  height:40px;
  border-radius:12px;
  border:none;
  font-size:20px;
  font-weight:700;
  cursor:pointer;
  background:#f2f3ff;
  box-shadow:inset 0 0 0 1px #e2e3fb;
  transition:.25s;
}

.qty-btn:hover:not(:disabled){
  background:#dde0ff;
}

.qty-btn:disabled{
  opacity:.45;
  cursor:not-allowed;
}

.qty-value{
  font-size:18px;
  font-weight:700;
}

/* Remove button */
.remove-btn{
  border:none;
  padding:10px 22px;
  border-radius:14px;
  background:linear-gradient(135deg,#ff4d4d,#ff2a2a);
  color:#fff;
  font-weight:700;
  cursor:pointer;
  box-shadow:0 10px 20px rgba(255,77,77,.25);
  transition:.25s;
}

.remove-btn:hover{
  transform:translateY(-1px);
  box-shadow:0 14px 26px rgba(255,77,77,.35);
}

/* Totals & actions */
.cart-total{
  text-align:right;
  font-size:24px;
  font-weight:800;
  margin-top:22px;
}

.cart-actions{
  display:flex;
  justify-content:space-between;
  margin-top:32px;
  gap:18px;
}

.btn{
  padding:14px 34px;
  border-radius:16px;
  text-decoration:none;
  font-weight:700;
  color:white;
  display:inline-block;
  transition:.25s;
}

/* Buttons */
.btn-add{
  background:linear-gradient(135deg,#5a8bff,#3a69ff);
  box-shadow:0 14px 28px rgba(90,139,255,.28);
}
.btn-add:hover{ transform:translateY(-1px); }

.btn-checkout{
  background:linear-gradient(135deg,#39d98a,#16b45d);
  box-shadow:0 14px 28px rgba(57,217,138,.28);
}
.btn-checkout:hover{ transform:translateY(-1px); }

/* Empty cart */
.empty-cart{
  text-align:center;
  font-size:20px;
  padding:42px;
  color:#666;
}

/* Responsive */
@media(max-width:640px){
  .cart-item{
    flex-direction:column;
    gap:14px;
    align-items:flex-start;
  }
  .cart-actions{
    flex-direction:column;
  }
}
</style>

</head>

<body>
<div class="overlay"></div>

<div class="cart-wrapper">

<div class="cart-title">🛒 Your Cart</div>

<%
Cart cart = (Cart) session.getAttribute("cart");

if(cart == null || cart.getItems().isEmpty()){
%>
    <div class="empty-cart">Your cart is empty</div>
<%
}else{
    Map<Integer, CartItem> items = cart.getItems();
    Integer restaurantid = (Integer) session.getAttribute("restaurantid");

    for(CartItem item : items.values()){
%>

<div class="cart-item">

    <div>
        <div class="item-name"><%= item.getName() %></div>
        <div class="item-price">₹ <%= item.getPrice() %></div>
    </div>

    <div class="qty-controls">

        <form action="cart" method="post">
            <input type="hidden" name="restaurantid" value="<%= restaurantid %>">
            <input type="hidden" name="itemId" value="<%= item.getMenuId() %>">
            <input type="hidden" name="quantity" value="<%= item.getQuantity()-1 %>">
            <input type="hidden" name="action" value="update">
            <button class="qty-btn" <% if(item.getQuantity()==1){ %>disabled<% } %>>−</button>
        </form>

        <div class="qty-value"><%= item.getQuantity() %></div>

        <form action="cart" method="post">
            <input type="hidden" name="restaurantid" value="<%= restaurantid %>">
            <input type="hidden" name="itemId" value="<%= item.getMenuId() %>">
            <input type="hidden" name="quantity" value="<%= item.getQuantity()+1 %>">
            <input type="hidden" name="action" value="update">
            <button class="qty-btn">+</button>
        </form>

    </div>

    <form action="cart" method="post">
        <input type="hidden" name="restaurantid" value="<%= restaurantid %>">
        <input type="hidden" name="itemId" value="<%= item.getMenuId() %>">
        <input type="hidden" name="action" value="remove">
        <button class="remove-btn">Remove</button>
    </form>

</div>

<% } %>

<div class="cart-total">
    Total: ₹ <%= cart.getTotalAmount() %>
</div>

<div class="cart-actions">
    <a href="menu?restaurantId=<%= restaurantid %>" class="btn btn-add">
        ➕ Add More
    </a>

    <a href="Checkout.jsp" class="btn btn-checkout">
        Proceed to Checkout
    </a>
</div>

<% } %>

</div>
</body>
</html>
