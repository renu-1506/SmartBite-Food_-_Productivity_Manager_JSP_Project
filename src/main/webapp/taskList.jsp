<%@page import="java.sql.Connection"%>
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    errorPage="errorPage.jsp" %>


<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>

<%
    String url =
        "jdbc:mysql://localhost:3306/smart_bite";

    String user = "root";
    String pass = "YOUR_MYSQL_PASSWORD";

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection conn =
        DriverManager.getConnection(
            url,
            user,
            pass
        );


    PreparedStatement pstmt =
        conn.prepareStatement("SELECT * FROM tasks ORDER BY id DESC");

    ResultSet rs =
        pstmt.executeQuery();
%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Task List - SmartBite</title>
    
    <style>

        body {
            margin: 0;
            font-family: "Segoe UI", Arial;
            background: #f4f8f6;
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
            padding: 15px;
            background: linear-gradient(135deg,#11998e,#38ef7d);
            color: white;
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

        .links {
            text-align: center;
            margin-top: 25px;
        }

        .links a {
            display: inline-block;
            background: #087f5b;
            color: white;
            padding: 11px 18px;
            margin: 5px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
        }

        @media(max-width:700px) {

            .card {
                overflow-x: auto;
                padding: 10px;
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

        <h1>✅ Productivity Tasks</h1>

        <table>

            <tr>
                <th>ID</th>
                <th>Task</th>
                <th>Priority</th>
                <th>Status</th>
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
                    <%= rs.getString("task_name") %>
                </td>

                <td>
                    <%= rs.getString("priority") %>
                </td>

                <td>
                    <%= rs.getString("status") %>
                </td>

                <td>

                    <a class="edit"
                       href="editTask.jsp?id=<%= rs.getInt("id") %>">
                        ✏ Edit
                    </a>

                    &nbsp; | &nbsp;

                    <a class="delete"
                       href="deleteTask.jsp?id=<%= rs.getInt("id") %>"
                       onclick="return confirm('Are you sure you want to delete this task?');">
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

        <div class="links">

            <a href="addTask.jsp">➕ Add Task</a>

            <a href="dashboard.jsp">⬅ Dashboard</a>

        </div>

    </div>

</div>


</body>
</html>