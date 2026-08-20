<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    errorPage="errorPage.jsp" %>

<%@page import="java.sql.Connection"%>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.PreparedStatement" %>

<%
    String message = "";

    String taskName = request.getParameter("taskName");
    String priority = request.getParameter("priority");

    if (taskName != null && priority != null
        && !taskName.trim().equals("")) {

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
            conn.prepareStatement("INSERT INTO tasks(task_name, priority, status) "
                    + "VALUES (?, ?, 'Pending')");

        pstmt.setString(1, taskName);
        pstmt.setString(2, priority);

        int result = pstmt.executeUpdate();

        if (result > 0) {
            message = "Task added successfully!";
        }

        pstmt.close();
        conn.close();
    }
%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Add Task - SmartBite</title>
    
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
            text-align: center;
            margin-bottom: 20px;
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

        <h1>📝 Add Productivity Task</h1>

        <% if (!message.equals("")) { %>

            <div class="success">
                ✓ <%= message %>
            </div>

        <% } %>

        <form action="addTask.jsp" method="post">

            <label>Task Name</label>

            <input type="text"
                   name="taskName"
                   placeholder="Example: Complete Java Assignment"
                   required>

            <label>Priority</label>

            <select name="priority">

                <option value="High">🔴 High</option>
                <option value="Medium">🟠 Medium</option>
                <option value="Low">🟢 Low</option>

            </select>

            <input type="submit"
                   value="💾 Save Task">

        </form>

        <div class="links">

            <a href="taskList.jsp">✅ View Tasks</a>

            &nbsp; | &nbsp;

            <a href="dashboard.jsp">⬅ Dashboard</a>

        </div>

    </div>

</div>


</body>
</html>