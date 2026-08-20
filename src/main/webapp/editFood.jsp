<%@page import="java.sql.Connection"%>
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    errorPage="errorPage.jsp" %>


<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>

<%
    String url = "jdbc:mysql://localhost:3306/smart_bite";
    String user = "root";
    String pass = "YOUR_MYSQL_PASSWORD";

    String id = request.getParameter("id");

    String foodName = "";
    String calories = "";
    String mealType = "";

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection conn =
        DriverManager.getConnection(url, user, pass);

    if ("POST".equalsIgnoreCase(request.getMethod())) {

       
        PreparedStatement updatePstmt =
            conn.prepareStatement("UPDATE food SET food_name=?, calories=?, meal_type=? "
                    + "WHERE id=?");

        updatePstmt.setString(1, request.getParameter("foodName"));
        updatePstmt.setInt(
            2,
            Integer.parseInt(request.getParameter("calories"))
        );
        updatePstmt.setString(
            3,
            request.getParameter("mealType")
        );
        updatePstmt.setInt(
            4,
            Integer.parseInt(id)
        );

        updatePstmt.executeUpdate();

        updatePstmt.close();
        conn.close();

        response.sendRedirect("foodList.jsp");
        return;
    }

    
    PreparedStatement pstmt =
        conn.prepareStatement("SELECT * FROM food WHERE id=?");

    pstmt.setInt(1, Integer.parseInt(id));

    ResultSet rs = pstmt.executeQuery();

    if (rs.next()) {

        foodName = rs.getString("food_name");
        calories = String.valueOf(rs.getInt("calories"));
        mealType = rs.getString("meal_type");
    }

    rs.close();
    pstmt.close();
    conn.close();
%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Edit Food - SmartBite</title>
    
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
            margin-bottom: 20px;
            border: 1px solid #cfd8dc;
            border-radius: 8px;
            font-size: 15px;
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

        .back {
            display: block;
            text-align: center;
            margin-top: 20px;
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

        <h1>✏ Edit Food</h1>

        <form action="editFood.jsp?id=<%= id %>" method="post">

            <label>Food Name</label>

            <input type="text"
                   name="foodName"
                   value="<%= foodName %>"
                   required>

            <label>Calories</label>

            <input type="number"
                   name="calories"
                   value="<%= calories %>"
                   required>

            <label>Meal Type</label>

            <select name="mealType">

                <option value="Breakfast"
                    <%= "Breakfast".equals(mealType) ? "selected" : "" %>>
                    Breakfast
                </option>

                <option value="Lunch"
                    <%= "Lunch".equals(mealType) ? "selected" : "" %>>
                    Lunch
                </option>

                <option value="Dinner"
                    <%= "Dinner".equals(mealType) ? "selected" : "" %>>
                    Dinner
                </option>

                <option value="Snack"
                    <%= "Snack".equals(mealType) ? "selected" : "" %>>
                    Snack
                </option>

            </select>

            <input type="submit"
                   value="💾 Update Food">

        </form>

        <a class="back" href="foodList.jsp">
            ⬅ Back to Food List
        </a>

    </div>

</div>
</body>
</html>