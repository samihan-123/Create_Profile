<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Profile</title>

<style>
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
  }

  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
  }

  .profile-container {
    background: #fff;
    width: 90%;
    max-width: 480px;
    padding: 40px 35px;
    border-radius: 20px;
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
    text-align: center;
    animation: fadeIn 0.8s ease-in-out;
  }

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(-10px); }
    to { opacity: 1; transform: translateY(0); }
  }

  h1 {
    color: #333;
    font-size: 28px;
    margin-bottom: 15px;
  }

  .session-info {
    color: #555;
    font-size: 16px;
    margin-bottom: 25px;
  }

  .details {
    text-align: left;
    margin-bottom: 25px;
  }

  .details p {
    background: #f4f4f9;
    padding: 10px 15px;
    border-radius: 8px;
    margin-bottom: 10px;
    font-size: 15px;
    color: #333;
  }

  .details span {
    font-weight: bold;
    color: #5a67d8;
  }

  a {
    display: inline-block;
    text-decoration: none;
    background: linear-gradient(135deg, #667eea, #764ba2);
    color: white;
    padding: 12px 25px;
    border-radius: 8px;
    font-weight: 500;
    transition: 0.3s ease;
    margin: 8px;
  }

  a:hover {
    background: linear-gradient(135deg, #5a67d8, #6b46c1);
    transform: scale(1.05);
  }

  @media (max-width: 600px) {
    .profile-container {
      padding: 25px 20px;
      border-radius: 15px;
    }

    h1 {
      font-size: 22px;
    }

    .details p {
      font-size: 14px;
    }
  }
</style>
</head>

<body>
  <div class="profile-container">
    <%
      UserBean ub = (UserBean)application.getAttribute("UserBean");
      String fn = (String)request.getAttribute("fname");
      String pwd = ub.getU_pwd();
      String confidentialpwd = pwd.substring(0,1) + "*****" + pwd.substring(pwd.length()-1);
    %>

    <h1>Welcome, <%= ub.getU_fname() %>!</h1>
    <p class="session-info">
      <% if(fn != null) { %>
        This session belongs to <strong><%= fn %></strong>
      <% } %>
    </p>

    <div class="details">
      <p><span>Username:</span> <%= ub.getU_name() %></p>
      <p><span>Password:</span> <%= confidentialpwd %></p>
      <p><span>First Name:</span> <%= ub.getU_fname() %></p>
      <p><span>Last Name:</span> <%= ub.getU_lname() %></p>
      <p><span>Email:</span> <%= ub.getU_mail() %></p>
      <p><span>Phone:</span> <%= ub.getU_phone() %></p>
    </div>

    <a href="edit">Edit Profile</a>
    <a href="logout">Logout</a>
  </div>
</body>
</html>
