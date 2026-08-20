<%@page import="java.sql.Connection"%>
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    errorPage="errorPage.jsp" %>


<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.PreparedStatement" %>

<%
    String id = request.getParameter("id");

    String url = "jdbc:mysql://localhost:3306/smart_bite";
    String user = "root";
    String pass = "YOUR_MYSQL_PASSWORD";

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection conn =
        DriverManager.getConnection(url, user, pass);

   

    PreparedStatement pstmt =
        conn.prepareStatement("DELETE FROM food WHERE id=?");

    pstmt.setInt(1, Integer.parseInt(id));

    pstmt.executeUpdate();

    pstmt.close();
    conn.close();

    response.sendRedirect("foodList.jsp");
%>