<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Restaurant" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurants Near You</title>

<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

/* ---------- APP STYLE BACKGROUND ---------- */
body{
  margin:0;
  background:#fff2e6;  /* Updated background color */
  font-family:"Poppins","Segoe UI",Arial,sans-serif;
  color:#333;
}

/* ---------- NAVBAR ---------- */
.navbar{
  display:flex;
  align-items:center;
  justify-content:space-between;
  padding:16px 60px;
  background:#ff5722;
  box-shadow:0 4px 15px rgba(0,0,0,0.1);
  position:sticky;
  top:0;
  z-index:20;
  transition:0.3s;
}

.navbar:hover{
  background:#ff7043;
}

.brand{
  font-size:28px;
  font-weight:900;
  color:#fff;
  letter-spacing:1px;
}

.navbar a{
  margin-left:24px;
  text-decoration:none;
  color:#fff;
  font-weight:600;
  transition:0.3s;
  position:relative;
}

.navbar a::after{
  content:'';
  position:absolute;
  width:0;
  height:2px;
  left:0;
  bottom:-4px;
  background:#fff;
  transition:0.3s;
}

.navbar a:hover::after{
  width:100%;
}

.navbar a:hover{color:#ffe0b2;}

/* ---------- HEADER ---------- */
.hero{
  padding:50px 60px 30px;
  text-align:center;
  background:linear-gradient(90deg,#ff7043,#ffab91);
  border-radius:0 0 30px 30px;
  color:#fff;
}

.hero h1{
  margin:0;
  font-size:38px;
  font-weight:900;
  letter-spacing:1px;
}

.hero p{
  margin-top:10px;
  font-size:16px;
  color:#fffde7;
  letter-spacing:0.5px;
}

/* ---------- GRID ---------- */
.container{
  padding:40px 60px 60px;
  display:grid;
  grid-template-columns:repeat(auto-fit, minmax(280px, 1fr));
  gap:28px;
  justify-items:center;
}

/* ---------- CARD ---------- */
.card-link{text-decoration:none;color:inherit;}

.card{
  width:100%;
  max-width:350px;
  border-radius:20px;
  background:#fff;
  border:1px solid #f2f2f2;
  overflow:hidden;
  box-shadow:0 12px 35px rgba(0,0,0,0.08);
  transition:.35s;
  position:relative;
}

.card:hover{
  transform:translateY(-8px);
  box-shadow:0 25px 70px rgba(0,0,0,0.15);
}

/* ---------- IMAGE AREA ---------- */
.card-top{
  position:relative;
  overflow:hidden;
}

.card img{
  width:100%;
  height:220px;
  object-fit:cover;
  border-radius:20px 20px 0 0;
  transition:transform .35s;
}

.card:hover img{
  transform:scale(1.1);
}

/* offer pill */
.offer{
  position:absolute;
  left:12px;
  bottom:12px;
  background:linear-gradient(45deg,#ff5722,#ff9800);
  color:#fff;
  padding:6px 14px;
  border-radius:14px;
  font-size:13px;
  font-weight:700;
  opacity:.95;
  box-shadow:0 2px 8px rgba(0,0,0,0.15);
}

/* ---------- CARD BODY ---------- */
.card-body{
  padding:18px 22px 22px;
}

.title{
  font-size:21px;
  font-weight:800;
  color:#222;
  margin-bottom:6px;
  letter-spacing:0.5px;
}

/* rating + meta */
.meta{
  display:flex;
  align-items:center;
  flex-wrap:wrap;
  gap:8px;
  font-size:13px;
  color:#555;
  margin:6px 0;
}

.rating-pill{
  background:#ffcc00;
  color:#333;
  padding:4px 10px;
  border-radius:12px;
  font-weight:700;
  display:flex;
  align-items:center;
  gap:4px;
  font-size:12px;
}

/* cuisine + ETA */
.meta span:last-child{
  color:#777;
  font-size:12px;
}

/* address text */
.details{
  color:#777;
  font-size:13px;
  line-height:1.5;
  margin-top:8px;
}

/* status badge */
.status-badge{
  margin-top:14px;
  display:inline-block;
  padding:8px 16px;
  border-radius:50px;
  font-size:12px;
  font-weight:700;
  letter-spacing:0.5px;
  text-transform:uppercase;
}

.status-active{background:#e8f5e9;color:#2e7d32;}
.status-inactive{background:#ffebee;color:#c62828;}

/* ---------- MOBILE ---------- */
@media(max-width:780px){
  .navbar{padding:14px 20px;}
  .hero{padding:30px 20px 20px;}
  .hero h1{font-size:28px;}
  .hero p{font-size:14px;}
  .container{padding:25px 20px 50px;}
  .card img{height:180px;}
  .card{max-width:100%;}
}

</style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
  <div class="brand">TastyBites</div>
  <div>
    <a href="home.jsp">Home</a>
    <a href="cart.jsp">Cart</a>
    <a href="profile.jsp">Profile</a>
    <a href="<%=request.getContextPath()%>/Login.jsp">Login</a>
  </div>
</div>

<!-- HEADER -->
<div class="hero">
  <h1>Restaurants Near You</h1>
  <p>Hand-picked favorites delivering great food around you</p>
</div>

<!-- GRID -->
<div class="container">

<%
Object obj = request.getAttribute("allRestaurants");
if (obj != null) {
  List<Restaurant> restaurants = (List<Restaurant>) obj;

  if (!restaurants.isEmpty()) {
    for (Restaurant r : restaurants) {
%>

<a class="card-link" href="menu?restaurantId=<%= r.getRestaurantid() %>">
<div class="card">

  <div class="card-top">
    <img src="<%= r.getImagePath()!=null && !r.getImagePath().isEmpty()
      ? r.getImagePath() : "images/default.jpg" %>">
    <span class="offer">20% OFF</span>
  </div>

  <div class="card-body">
    <div class="title"><%= r.getName() %></div>

    <div class="meta">
      <span class="rating-pill">⭐ <%= r.getRating() %></span>
      <span><i class="fa-regular fa-clock"></i> <%= r.getEta() %> mins</span>
      <span><%= r.getCuisineType() %></span>
    </div>

    <div class="details">
      📍 <%= r.getAddress() %><br>
      ☎ <%= r.getPhone() %>
    </div>

    <span class="status-badge <%= r.getIsActive()? "status-active":"status-inactive" %>">
      <%= r.getIsActive()? "OPEN" : "CLOSED" %>
    </span>
  </div>

</div>
</a>

<%
    }
  } else {
%>
<h3 style="grid-column:1/-1;text-align:center;">No restaurants found.</h3>
<%
  }
}
%>

</div>
</body>
</html>
