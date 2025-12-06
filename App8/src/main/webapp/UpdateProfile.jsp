<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Home</title>

<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        height: 100vh;
        display: flex;
        justify-content: center;   /* Horizontal center */
        align-items: center;       /* Vertical center */
        background: #dce3f2;       /* Light blue background */
    }

    .container {
        background: white;
        width: 400px;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0px 0px 15px rgba(0,0,0,0.2);
        text-align: center;
    }

    h1 {
        color: #333;
        margin-bottom: 10px;
    }

    .msg {
        margin-top: 15px;
        font-size: 18px;
        color: #007bff;
    }

    .session {
        margin-top: 10px;
        font-size: 17px;
        color: #444;
    }

    a {
        display: block;
        margin-top: 15px;
        text-decoration: none;
        background: #007bff;
        padding: 10px;
        border-radius: 6px;
        color: white;
        font-size: 18px;
        transition: 0.3s;
    }

    a:hover {
        background: #0056b3;
    }
</style>

</head>
<body>

<div class="container">
    <h1>Welcome User</h1>

    <%
        String data = (String) request.getAttribute("msg");
        String fn = (String) request.getAttribute("fname");
        UserBean ub = (UserBean) application.getAttribute("UserBean");
    %>

    <div class="session">
        This session belongs to <b><%= fn %></b>
    </div>

    <div class="msg">
        <%= data %>
    </div>

    <a href="view">View Profile</a>
    <a href="Logout">Logout</a>
</div>

</body>
</html>
