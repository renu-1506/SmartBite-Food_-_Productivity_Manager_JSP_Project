<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    errorPage="errorPage.jsp" %>

<%@ taglib prefix="c"
    uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>SmartBite Dashboard</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f4f8f6;
            color: #263238;
        }

        .container {
            width: 90%;
            max-width: 1000px;
            margin: 35px auto;
        }

        .welcome-card {
            background: white;
            padding: 30px;
            border-radius: 18px;
            text-align: center;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        }

        h1 {
            color: #087f5b;
        }

        h2 {
            color: #159957;
        }

        .options {
            display: grid;
            grid-template-columns: repeat(auto-fit,minmax(200px,1fr));
            gap: 18px;
            margin-top: 25px;
        }

        .option {
            background: white;
            padding: 25px;
            border-radius: 15px;
            text-align: center;
            text-decoration: none;
            color: #087f5b;
            font-size: 17px;
            font-weight: bold;
            box-shadow: 0 7px 20px rgba(0,0,0,0.07);
            transition: 0.3s;
        }

        .option:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.12);
            background: #edfaf4;
        }

        .status {
            margin-top: 30px;
            background: linear-gradient(135deg,#11998e,#38ef7d);
            color: white;
            padding: 25px;
            border-radius: 16px;
            text-align: center;
        }

        .back {
            display: inline-block;
            margin-top: 25px;
            padding: 10px 18px;
            background: #087f5b;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }

    </style>

</head>

<body>

<%@ include file="header.jsp" %>

<div class="container">

    <div class="welcome-card">

        <h1>📊 SmartBite Dashboard</h1>

        <c:set var="username"
               value="${sessionScope.userName}" />

        <c:if test="${empty username}">
            <c:set var="username" value="Guest" />
        </c:if>

        <h2>Hello, ${username}! 👋</h2>

        <p>
            Welcome to your food and productivity manager.
        </p>

    </div>

    <div class="options">

        <a class="option" href="addFood.jsp">
            🍎<br>
            Add Food
        </a>

        <a class="option" href="foodList.jsp">
            🍽<br>
            View Food
        </a>

        <a class="option" href="addTask.jsp">
            📝<br>
            Add Task
        </a>

        <a class="option" href="taskList.jsp">
            ✅<br>
            View Tasks
        </a>

        <a class="option" href="tips.jsp">
            💡<br>
            Smart Tips
        </a>

    </div>

    <c:set var="score" value="85" />

    <div class="status">

        <h2 style="color:white;">Productivity Status</h2>

        <c:choose>

            <c:when test="${score >= 80}">
                <h3 style="color:white;">
                    🌟 Excellent Productivity!
                </h3>
            </c:when>

            <c:when test="${score >= 50}">
                <h3 style="color:white;">
                    👍 Good Productivity!
                </h3>
            </c:when>

            <c:otherwise>
                <h3 style="color:white;">
                    💪 Try to improve your productivity.
                </h3>
            </c:otherwise>

        </c:choose>

    </div>

    <div style="text-align:center;">
        <a class="back" href="index.jsp">
            ⬅ Back to Home
        </a>
    </div>

</div>

</body>
</html>