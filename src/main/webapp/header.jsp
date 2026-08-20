<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<style>

    .smart-header {
        background: linear-gradient(135deg, #11998e, #38ef7d);
        padding: 20px;
        color: white;
        text-align: center;
        box-shadow: 0 5px 18px rgba(0,0,0,0.12);
    }

    .smart-header h2 {
        margin: 0 0 5px;
        color: white;
        font-size: 28px;
    }

    .smart-header p {
        margin: 0 0 15px;
        color: white;
        font-size: 14px;
    }

    .nav {
        display: flex;
        justify-content: center;
        flex-wrap: wrap;
        gap: 7px;
    }

    .nav a {
        color: white;
        text-decoration: none;
        padding: 9px 14px;
        border-radius: 20px;
        font-size: 14px;
        font-weight: bold;
        transition: 0.3s;
    }

    .nav a:hover {
        background: rgba(255,255,255,0.25);
        transform: translateY(-2px);
    }

</style>

<div class="smart-header">

    <h2>🍎 SmartBite</h2>

    <p>Eat Smart. Work Smart. Live Better!</p>

    <div class="nav">

        <a href="index.jsp">🏠 Home</a>

        <a href="dashboard.jsp">📊 Dashboard</a>

        <a href="addFood.jsp">🍎 Add Food</a>

        <a href="foodList.jsp">🍽 Food List</a>

        <a href="addTask.jsp">📝 Add Task</a>

        <a href="taskList.jsp">✅ Task List</a>

        <a href="tips.jsp">💡 Smart Tips</a>

    </div>

</div>