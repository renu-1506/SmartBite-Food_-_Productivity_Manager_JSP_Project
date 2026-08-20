<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    errorPage="errorPage.jsp" %>

<%@ taglib prefix="c"
    uri="http://java.sun.com/jsp/jstl/core" %>
    
    <%!
    String[] smartTips = {
        "Drink enough water",
        "Eat fresh fruits",
        "Avoid excessive junk food",
        "Take regular breaks",
        "Exercise regularly",
        "Complete important tasks first",
        "Get enough sleep"
    };
%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Smart Tips - SmartBite</title>
    
    <style>

        body {
            margin: 0;
            font-family: "Segoe UI", Arial;
            background: linear-gradient(135deg,#eefaf4,#f7fff9);
            color: #263238;
        }

        .container {
            width: 90%;
            max-width: 850px;
            margin: 40px auto;
        }

        .card {
            background: white;
            padding: 35px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        }

        h1 {
            text-align: center;
            color: #087f5b;
        }

        .tip {
            display: flex;
            align-items: center;
            gap: 15px;
            background: #f3faf6;
            padding: 16px;
            margin: 12px 0;
            border-radius: 12px;
            border-left: 5px solid #38ef7d;
            transition: 0.3s;
        }

        .tip:hover {
            transform: translateX(6px);
            background: #e7f8ef;
        }

        .number {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            background: #11998e;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .formula {
            margin-top: 30px;
            padding: 25px;
            background: linear-gradient(135deg,#11998e,#38ef7d);
            color: white;
            border-radius: 15px;
            text-align: center;
        }

        .formula h3 {
            color: white;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: #087f5b;
            text-decoration: none;
            font-weight: bold;
        }

    </style>
    
</head>

<body>

<%@ include file="header.jsp" %>

<div class="container">

    <div class="card">

        <h1>💡 SmartBite Healthy Tips</h1>

        <c:forEach
            var="tip"
            items="<%= smartTips %>"
            varStatus="status">

            <div class="tip">

                <div class="number">
                    ${status.count}
                </div>

                <div>
                    <strong>Tip ${status.count}:</strong>
                    ${tip}
                </div>

            </div>

        </c:forEach>

        <div class="formula">

            <h3>🌱 SmartBite Formula</h3>

            <p>
                Healthy Food + Good Planning + Productivity
                = Smart Lifestyle
            </p>

        </div>

        <a class="back" href="dashboard.jsp">
            ⬅ Back to Dashboard
        </a>

    </div>

</div>

</body>
</html>