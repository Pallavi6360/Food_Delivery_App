<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Order Placed</title>
    <style>
    body {
        font-family: 'Segoe UI', sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: white;

        /* Background Image + Overlay */
        background: 
            linear-gradient(135deg, rgba(0,198,255,0.6), rgba(0,114,255,0.6)),
            url('images/resta2.jpg');
        background-position: center;
        background-size: cover;
        background-repeat: no-repeat;
    }

    .box {
        text-align: center;
        background: rgba(255,255,255,0.20);
        padding: 40px;
        border-radius: 15px;
        backdrop-filter: blur(12px);
        animation: pop 0.5s ease;
        width: 350px;
    }

    @keyframes pop {
        from { transform: scale(0.8); opacity: 0; }
        to { transform: scale(1); opacity: 1; }
    }

    a {
        background: white;
        color: #0072ff;
        padding: 10px 20px;
        border-radius: 8px;
        text-decoration: none;
        margin-top: 20px;
        display: inline-block;
        font-weight: bold;
    }
</style>
</head>
<body>
   <div class="box">
        <h2 style="font-size: 28px;">Thank You!</h2>

        <p style="font-size: 22px; font-weight: bold;">
            Your order is confirmed.
        </p>


        <a href="home">Back to Home</a>
   </div>
</body>
</html>
