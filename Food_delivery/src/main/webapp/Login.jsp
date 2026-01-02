<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Login</title>

<style>
*{
  box-sizing:border-box;
  font-family:"Segoe UI", Poppins, Arial, sans-serif;
}

body{
  margin:0;
  height:100vh;
  display:flex;
  justify-content:center;
  align-items:center;
  background:linear-gradient(145deg,#1f2235,#3c3e58,#6a6d92);
}

/* Card */
.login-box{
  width:380px;
  padding:28px;
  border-radius:20px;
  background:linear-gradient(145deg,#505273,#6f7395,#8588a8);
  color:#fff;
  box-shadow:0 25px 50px rgba(0,0,0,.35);
}

/* Title */
.title{
  text-align:center;
  font-size:24px;
  font-weight:700;
  margin-bottom:6px;
}

.subtitle{
  text-align:center;
  font-size:13px;
  opacity:.85;
  margin-bottom:18px;
}

/* Input Group */
.field{
  margin-top:12px;
}

.field label{
  font-size:13px;
  opacity:.9;
}

.field input{
  width:100%;
  padding:11px 12px;
  margin-top:6px;
  border-radius:12px;
  border:1px solid rgba(255,255,255,.35);
  background:rgba(255,255,255,.15);
  color:#fff;
  outline:none;
  transition:.25s;
}

.field input::placeholder{
  color:#e4e4e4;
  opacity:.8;
}

.field input:focus{
  border-color:#8fd4ff;
  box-shadow:0 0 0 2px rgba(143,212,255,.35);
}

/* Error Message */
.msg{
  background:#ffe4e4;
  color:#b00000;
  border:1px solid #ffbcbc;
  padding:8px;
  border-radius:10px;
  font-size:13px;
  text-align:center;
}

/* Button */
button{
  width:100%;
  margin-top:18px;
  padding:12px;
  border-radius:14px;
  border:none;
  cursor:pointer;
  font-weight:600;
  font-size:15px;
  color:#fff;
  background:linear-gradient(135deg,#ff7a4a,#ff4e3a);
  transition:.25s;
}

button:hover{
  transform:translateY(-2px);
  box-shadow:0 12px 24px rgba(0,0,0,.35);
}

/* Register Link */
.register{
  text-align:center;
  margin-top:14px;
  font-size:13px;
}

.register a{
  color:#9fd2ff;
  text-decoration:none;
  font-weight:600;
}

.register a:hover{
  text-decoration:underline;
}
</style>
</head>

<body>

<div class="login-box">

  <h2 class="title">Welcome Back</h2>
  <p class="subtitle">Login to continue ordering your favourite food</p>

  <%
    String err = (String)request.getAttribute("error");
    if(err != null){
  %>
  <p class="msg"><%= err %></p>
  <% } %>

  <form action="<%=request.getContextPath()%>/login" method="post">

    <div class="field">
      <label>Username</label>
      <input type="text" name="username" placeholder="Enter Username" required>
    </div>

    <div class="field">
      <label>Password</label>
      <input type="password" name="password" placeholder="Enter Password" required>
    </div>

    <button type="submit">Login</button>
  </form>

  <div class="register">
    New user? <a href="register.jsp">Create an account</a>
  </div>

</div>

</body>
</html>
