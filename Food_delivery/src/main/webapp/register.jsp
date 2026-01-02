<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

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
.register-box{
  width:420px;
  padding:30px;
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

/* Field */
.field{
  margin-top:12px;
}

.field label{
  font-size:13px;
  opacity:.9;
}

.field input,
.field textarea{
  width:100%;
  padding:11px 12px;
  margin-top:6px;
  border-radius:12px;
  border:1px solid rgba(255,255,255,.35);
  background:rgba(255,255,255,.15);
  color:#fff;
  outline:none;
  resize:none;
  transition:.25s;
}

.field input::placeholder,
.field textarea::placeholder{
  color:#e4e4e4;
  opacity:.8;
}

.field input:focus,
.field textarea:focus{
  border-color:#8fd4ff;
  box-shadow:0 0 0 2px rgba(143,212,255,.35);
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

/* Login link */
.login-link{
  text-align:center;
  margin-top:14px;
  font-size:13px;
}

.login-link a{
  color:#9fd2ff;
  font-weight:600;
  text-decoration:none;
}

.login-link a:hover{
  text-decoration:underline;
}
</style>
</head>

<body>

<div class="register-box">

  <h2 class="title">Create Account</h2>
  <p class="subtitle">Join and start ordering your favourite food</p>

  <form action="<%=request.getContextPath()%>/register" method="post">

    <div class="field">
      <label>Name</label>
      <input type="text" name="name" placeholder="Enter Full Name" required>
    </div>

    <div class="field">
      <label>Username</label>
      <input type="text" name="username" placeholder="Choose a username" required>
    </div>

    <div class="field">
      <label>Password</label>
      <input type="password" name="password" placeholder="Create a password" required>
    </div>

    <div class="field">
      <label>Email</label>
      <input type="email" name="email" placeholder="Enter email address" required>
    </div>

    <div class="field">
      <label>Address</label>
      <textarea name="address" rows="2" placeholder="Enter delivery address" required></textarea>
    </div>

    <button type="submit">Register</button>
  </form>

  <div class="login-link">
    Already have an account?
    <a href="login.jsp">Login here</a>
  </div>

</div>

</body>
</html>
