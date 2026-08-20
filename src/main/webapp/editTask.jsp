<%@page import="java.sql.Connection"%>
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    errorPage="errorPage.jsp" %>


<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>

<%
    String id = request.getParameter("id");

    String url ="jdbc:mysql://localhost:3306/smart_bite";
    String user = "root";
    String pass = "YOUR_MYSQL_PASSWORD";

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection conn =
        DriverManager.getConnection(url,user,pass);

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        PreparedStatement pstmt =
            conn.prepareStatement("UPDATE tasks SET task_name=?, priority=?, status=? "
                    + "WHERE id=?");

        pstmt.setString(1,request.getParameter("taskName"));
        pstmt.setString(2,request.getParameter("priority"));
        pstmt.setString(3,request.getParameter("status"));
        pstmt.setInt(4,Integer.parseInt(id));
        pstmt.executeUpdate();

        pstmt.close();
        conn.close();

        response.sendRedirect("taskList.jsp");

        return;
    }

    PreparedStatement pstmt =
        conn.prepareStatement( "SELECT * FROM tasks WHERE id=?");

    pstmt.setInt(1, Integer.parseInt(id));

    ResultSet rs = pstmt.executeQuery();

    String taskName = "";
    String priority = "";
    String status = "";

    if (rs.next()) {

        taskName = rs.getString("task_name");
        priority = rs.getString("priority");
        status = rs.getString("status");
    }

    rs.close();
    pstmt.close();
    conn.close();
%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Edit Task - SmartBite</title>
    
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

        <h1>✏ Edit Task</h1>

        <form action="editTask.jsp?id=<%= id %>" method="post">

            <label>Task Name</label>

            <input type="text"
                   name="taskName"
                   value="<%= taskName %>"
                   required>

            <label>Priority</label>

            <select name="priority">

                <option value="High"
                    <%= "High".equals(priority) ? "selected" : "" %>>
                    🔴 High
                </option>

                <option value="Medium"
                    <%= "Medium".equals(priority) ? "selected" : "" %>>
                    🟠 Medium
                </option>

                <option value="Low"
                    <%= "Low".equals(priority) ? "selected" : "" %>>
                    🟢 Low
                </option>

            </select>

            <label>Status</label>

            <select name="status">

                <option value="Pending"
                    <%= "Pending".equals(status) ? "selected" : "" %>>
                    ⏳ Pending
                </option>

                <option value="Completed"
                    <%= "Completed".equals(status) ? "selected" : "" %>>
                    ✅ Completed
                </option>

            </select>

            <input type="submit"
                   value="💾 Update Task">

        </form>

        <a class="back" href="taskList.jsp">
            ⬅ Back to Tasks
        </a>

    </div>

</div>

</body>
</html>