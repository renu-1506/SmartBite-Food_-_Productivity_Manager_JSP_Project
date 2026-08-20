<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    errorPage="errorPage.jsp" %>

<%!
    String projectName = "SmartBite";

    public String getTagline() {
        return "Eat Smart. Work Smart. Live Better!";
    }
%>

<%
    String name = request.getParameter("name");

    if (name == null || name.trim().equals("")) {
        name = "Guest";
    }

    session.setAttribute("userName", name);
    application.setAttribute("projectName", projectName);
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <title>SmartBite - Food & Productivity Manager</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #e8f5e9, #f1f8e9);
            color: #263238;
            min-height: 100vh;
        }

        .hero {
            width: 90%;
            max-width: 900px;
            margin: 60px auto;
            background: white;
            padding: 45px;
            border-radius: 25px;
            text-align: center;
            box-shadow: 0 15px 40px rgba(0,0,0,0.12);
        }

        .logo {
            font-size: 60px;
        }

        h1 {
            color: #087f5b;
            font-size: 42px;
            margin: 5px 0;
        }

        h2 {
            color: #546e7a;
            font-weight: 500;
        }

        .tagline {
            color: #11998e;
            font-size: 19px;
            font-weight: bold;
            margin: 20px 0;
        }

        .welcome {
            font-size: 24px;
            color: #263238;
        }

        form {
            max-width: 500px;
            margin: 30px auto;
            padding: 25px;
            background: #f8fffb;
            border-radius: 15px;
        }

        label {
            display: block;
            text-align: left;
            font-weight: bold;
            margin-bottom: 8px;
        }

        input[type="text"] {
            width: 100%;
            padding: 13px;
            border: 1px solid #cfd8dc;
            border-radius: 8px;
            font-size: 16px;
        }

        input[type="text"]:focus {
            outline: none;
            border-color: #11998e;
            box-shadow: 0 0 0 3px rgba(17,153,142,0.12);
        }

        input[type="submit"] {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 9px;
            background: linear-gradient(135deg, #11998e, #38ef7d);
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 18px rgba(17,153,142,0.3);
        }

        .info {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-top: 25px;
        }

        .info-card {
            background: #f1f8f5;
            padding: 15px 20px;
            border-radius: 12px;
            min-width: 220px;
        }

        .info-card strong {
            color: #087f5b;
        }

        @media(max-width:600px) {
            .hero {
                width: 94%;
                padding: 25px 15px;
                margin: 25px auto;
            }

            h1 {
                font-size: 32px;
            }

            .logo {
                font-size: 45px;
            }
        }

    </style>

</head>

<body>

<div class="hero">

    <div class="logo">🍎</div>

    <h1>SmartBite</h1>

    <h2>Food & Productivity Manager</h2>

    <p class="tagline">
        <%= getTagline() %>
    </p>

    <hr>

    <p class="welcome">
        Welcome, <strong><%= name %></strong>! 👋
    </p>

    <form action="dashboard.jsp" method="get">

        <label>Enter Your Name</label>

        <input type="text"
               name="name"
               placeholder="Enter your name"
               required>

        <br><br>

        <input type="submit"
               value="Enter SmartBite">

    </form>

    <div class="info">

        <div class="info-card">
            📱 <strong>Project:</strong><br>
            <%= application.getAttribute("projectName") %>
        </div>

        <div class="info-card">
            🔐 <strong>Session ID:</strong><br>
            <%= session.getId() %>
        </div>

        <div class="info-card">
            🌐 <strong>Request:</strong><br>
            <%= request.getMethod() %>
        </div>

    </div>

</div>

</body>
</html>