<%@ page import="java.sql.Connection" %>
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    errorPage="errorPage.jsp" %>

<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.PreparedStatement" %>

<%
    String message = "";

    String foodName = request.getParameter("foodName");
    String calories = request.getParameter("calories");
    String mealType = request.getParameter("mealType");

    if (foodName != null && calories != null && mealType != null) {

        if (!foodName.trim().equals("")
                && !calories.trim().equals("")
                && !mealType.trim().equals("")) {

            Connection conn = null;
            PreparedStatement pstmt = null;

            try {

                Class.forName("com.mysql.cj.jdbc.Driver");

                String url =
                    "jdbc:mysql://localhost:3306/smart_bite";

                String user = "root";
                String pass = "YOUR_MYSQL_PASSWORD";

                conn = DriverManager.getConnection(
                    url, user, pass
                );

                pstmt = conn.prepareStatement(
                    "INSERT INTO food(food_name,calories,meal_type) VALUES(?,?,?)"
                );

                pstmt.setString(1, foodName);
                pstmt.setInt(2, Integer.parseInt(calories));
                pstmt.setString(3, mealType);

                int result = pstmt.executeUpdate();

                if (result > 0) {
                    message = "Food added successfully!";
                }

            } catch (Exception e) {

                throw new ServletException(
                    "Error while adding food: " + e.getMessage(), e
                );

            } finally {

                if (pstmt != null) {
                    pstmt.close();
                }

                if (conn != null) {
                    conn.close();
                }

            }
        }
    }
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Add Food - SmartBite</title>

    <style>

        body {
            margin: 0;
            font-family: "Segoe UI", Arial;
            background: #f4f8f6;
            color: #263238;
        }

        .container {
            width: 90%;
            max-width: 650px;
            margin: 40px auto;
        }

        .card {
            background: white;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.09);
        }

        h1 {
            text-align: center;
            color: #087f5b;
        }

        .success {
            padding: 14px;
            background: #e8f8ef;
            color: #087f5b;
            border-left: 5px solid #20a464;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 7px;
        }

        input[type=text],
        input[type=number],
        select {
            width: 100%;
            padding: 13px;
            border: 1px solid #cfd8dc;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 15px;
        }

        input:focus,
        select:focus {
            outline: none;
            border-color: #11998e;
        }

        input[type=submit] {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(135deg,#11998e,#38ef7d);
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .links {
            text-align: center;
            margin-top: 20px;
        }

        .links a {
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

        <h1>🍎 Add Food</h1>

        <% if (!message.equals("")) { %>

            <div class="success">
                <b>✓ <%= message %></b>
            </div>

        <% } %>

        <form action="addFood.jsp" method="post">

            <label>Food Name</label>

            <input type="text"
                   name="foodName"
                   placeholder="Example: Apple"
                   required>

            <label>Calories</label>

            <input type="number"
                   name="calories"
                   placeholder="Example: 95"
                   min="0"
                   required>

            <label>Meal Type</label>

            <select name="mealType">

                <option value="Breakfast">Breakfast</option>
                <option value="Lunch">Lunch</option>
                <option value="Dinner">Dinner</option>
                <option value="Snack">Snack</option>

            </select>

            <input type="submit"
                   value="💾 Save Food">

        </form>

        <div class="links">

            <a href="foodList.jsp">🍽 View Food</a>
            &nbsp; | &nbsp;
            <a href="dashboard.jsp">⬅ Dashboard</a>

        </div>

    </div>

</div>

</body>
</html>