<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.tap.model.Menu" %>

<!DOCTYPE html>
<html>
<head>
<title>Restaurant Menu</title>

<style>



/* General Reset */
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Poppins", Arial, sans-serif;
  background: #f7f8fa;
  color: #1f2937;
  line-height: 1.5;
}

/* Header */
header {
  background: #1e293b;
  color: #fff;
  padding: 20px 40px;
  font-size: 22px;
  font-weight: 700;
  letter-spacing: 0.5px;
  text-align: center;
  box-shadow: 0 3px 6px rgba(0, 0, 0, 0.1);
}

/* Menu Container */
.menu-container {
  max-width: 1200px;
  margin: 30px auto 50px;
  padding: 0 20px;
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
  gap: 24px;
}

/* Card */
.card {
  background: #ffffff;
  border-radius: 18px;
  overflow: hidden;
  border: 1px solid #e2e8f0;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.06);
  display: flex;
  flex-direction: column;
  transition: transform 0.3s, box-shadow 0.3s;
}

.card:hover {
  transform: translateY(-5px);
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.12);
}

/* Image */
.card img {
  width: 100%;
  height: 180px;
  object-fit: cover;
  transition: transform 0.3s;
}

.card:hover img {
  transform: scale(1.05);
}

/* Badge */
.badge {
  position: absolute;
  top: 12px;
  left: 12px;
  background: #f59e0b;
  color: #fff;
  padding: 5px 10px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
  text-transform: uppercase;
}

/* Image Wrapper */
.img-wrap {
  position: relative;
}

/* Card Content */
.card-content {
  padding: 16px 18px 10px;
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}

.card-content h3 {
  font-size: 18px;
  font-weight: 700;
  margin-bottom: 6px;
  color: #111827;
}

.card-content div {
  font-size: 14px;
  color: #4b5563;
  margin-bottom: 8px;
}

/* Price */
.price {
  font-weight: 700;
  font-size: 16px;
  color: #10b981;
}

/* Footer Row / Add Button */
.footer-row {
  padding: 12px 16px;
  display: flex;
  justify-content: flex-end;
  border-top: 1px solid #e5e7eb;
}

.add-btn {
  padding: 10px 18px;
  border: none;
  border-radius: 12px;
  background: #10b981;
  color: #fff;
  font-weight: 700;
  font-size: 14px;
  cursor: pointer;
  transition: background 0.2s, transform 0.2s;
}

.add-btn:hover {
  background: #059669;
  transform: scale(1.05);
}

/* Responsive */
@media (max-width: 768px) {
  .menu-container {
    grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
  }

  header {
    font-size: 20px;
    padding: 16px 20px;
  }
}

</style>
</head>

<body>

<header>Restaurant Menu</header>

<div class="menu-container">

<%
    List<Menu> menus = (List<Menu>) request.getAttribute("menus");

    if(menus != null && !menus.isEmpty()){
        for(Menu m : menus){
%>

<div class="card">

  <div class="img-wrap">
    <img src="<%= m.getImagePath() != null ? m.getImagePath() : "images/default.jpg" %>">
    <span class="badge">Best Seller</span>
  </div>

  <div class="card-content">

    <h3><%= m.getName() %></h3>
    <div><%= m.getDescription() %></div>
     <div class="price">₹<%= m.getPrice() %></div>
  </div>

 <form action="cart" method="post">
    <input type="hidden" name="action" value="add">
    <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
    <input type="hidden" name="restaurantid" value="<%= m.getRestaurantid() %>">
    <input type="hidden" name="quantity" value="1">
    <button type="submit" class="add-btn">Add To Cart</button>
</form>

</div>

<%
        }
    } else {
%>

<p style="padding:20px;">No menu items available.</p>

<%
    }
%>

</div>

</body>
</html>
