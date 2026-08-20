<%@ page import="java.sql.Connection" %>
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    errorPage="errorPage.jsp" %>

<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>

<%
    Class.forName("com.mysql.cj.jdbc.Driver");

    String url =
        "jdbc:mysql://localhost:3306/smart_bite";

    String user = "root";
    String pass = "YOUR_MYSQL_PASSWORD";

    Connection conn =
        DriverManager.getConnection(url, user, pass);

    PreparedStatement pstmt =
        conn.prepareStatement(
            "SELECT * FROM food ORDER BY id DESC"
        );

    ResultSet rs = pstmt.executeQuery();
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Food List - SmartBite</title>

    <style>

        body {
            margin: 0;
            font-family: "Segoe UI", Arial;
            background: #f4f8f6;
            color: #263238;
        }

        .container {
            width: 95%;
            max-width: 1100px;
            margin: 35px auto;
        }

        .card {
            background: white;
            padding: 30px;
            border-radius: 18px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        }

        h1 {
            text-align: center;
            color: #087f5b;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th {
            background: linear-gradient(135deg,#11998e,#38ef7d);
            color: white;
            padding: 15px;
        }

        td {
            padding: 13px;
            text-align: center;
            border-bottom: 1px solid #e0e8e4;
        }

        tr:hover td {
            background: #f0faf5;
        }

        .edit {
            color: #087f5b;
            text-decoration: none;
            font-weight: bold;
        }

        .delete {
            color: #d32f2f;
            text-decoration: none;
            font-weight: bold;
        }

        .bottom-links {
            text-align: center;
            margin-top: 25px;
        }

        .bottom-links a {
            display: inline-block;
            padding: 11px 18px;
            margin: 5px;
            background: #087f5b;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }

        @media(max-width:700px) {

            .card {
                padding: 10px;
                overflow-x: auto;
            }

            table {
                min-width: 650px;
            }

        }

    </style>

</head>

<body>

<%@ include file="header.jsp" %>

<div class="container">

    <div class="card">

        <h1>🍽 Food List</h1>

        <table>

            <tr>
                <th>ID</th>
                <th>Food Name</th>
                <th>Calories</th>
                <th>Meal Type</th>
                <th>Action</th>
            </tr>

            <%
                while (rs.next()) {
            %>

            <tr>

                <td>
                    <%= rs.getInt("id") %>
                </td>

                <td>
                    <%= rs.getString("food_name") %>
                </td>

                <td>
                    <%= rs.getInt("calories") %> kcal
                </td>

                <td>
                    <%= rs.getString("meal_type") %>
                </td>

                <td>

                    <a class="edit"
                       href="editFood.jsp?id=<%= rs.getInt("id") %>">
                        ✏ Edit
                    </a>

                    &nbsp; | &nbsp;

                    <a class="delete"
                       href="deleteFood.jsp?id=<%= rs.getInt("id") %>"
                       onclick="return confirm('Are you sure you want to delete this food?');">
                        🗑 Delete
                    </a>

                </td>

            </tr>

            <%
                }

                rs.close();
                pstmt.close();
                conn.close();
            %>

        </table>

        <div class="bottom-links">

            <a href="addFood.jsp">➕ Add Food</a>

            <a href="dashboard.jsp">⬅ Dashboard</a>

        </div>

    </div>

</div>

</body>
</html>