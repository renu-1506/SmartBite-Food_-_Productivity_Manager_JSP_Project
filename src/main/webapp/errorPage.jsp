<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isErrorPage="true" %>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>SmartBite Error</title>
    
    <style>

        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: "Segoe UI", Arial;
            background: linear-gradient(135deg,#fff3f3,#ffe8e8);
            color: #263238;
        }

        .error-card {
            width: 90%;
            max-width: 650px;
            background: white;
            padding: 40px;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 15px 40px rgba(0,0,0,0.12);
        }

        .icon {
            font-size: 60px;
        }

        h1 {
            color: #d32f2f;
        }

        .error-info {
            background: #fff5f5;
            border-left: 5px solid #d32f2f;
            padding: 18px;
            margin-top: 20px;
            text-align: left;
            border-radius: 8px;
        }

        .home {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 22px;
            background: #087f5b;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
        }

    </style>
    
</head>

<body>

<div class="error-card">

    <div class="icon">⚠️</div>

    <h1>SmartBite Error</h1>

    <p>
        Something went wrong while processing your request.
    </p>

    <div class="error-info">

        <p>
            <b>Exception Type:</b><br>
            <%= exception.getClass().getName() %>
        </p>

        <p>
            <b>Error Message:</b><br>
            <%= exception.getMessage() %>
        </p>

    </div>

    <a class="home" href="index.jsp">
        🏠 Return to SmartBite
    </a>

</div>
</body>
</html>