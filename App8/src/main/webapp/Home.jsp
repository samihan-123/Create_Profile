<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Dashboard</title>

<style>
  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    height: 100vh;
    margin: 0;
    display: flex;
    justify-content: center;
    align-items: center;
  }

  .dashboard-container {
    background: #ffffff;
    width: 90%;
    max-width: 450px;
    padding: 40px 35px;
    border-radius: 20px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
    text-align: center;
  }

  h1 {
    color: #333;
    margin-bottom: 20px;
  }

  p {
    font-size: 18px;
    margin-bottom: 25px;
    color: #444;
  }

  a {
    display: block;
    text-decoration: none;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    color: white;
    margin: 10px 0;
    padding: 12px;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 500;
    transition: 0.3s ease;
  }

  a:hover {
    background: linear-gradient(135deg, #2ebf91, #0f4675);
    transform: scale(1.03);
  }

  @media (max-width: 600px) {
    .dashboard-container {
      padding: 30px 20px;
      border-radius: 15px;
    }

    h1 {
      font-size: 24px;
    }

    a {
      font-size: 15px;
      padding: 10px;
    }
  }
</style>
</head>

<body>
  <div class="dashboard-container">
    <%
      UserBean ub = (UserBean)application.getAttribute("UserBean");
      if (ub != null) {
    %>
      <h1>Welcome <%= ub.getU_fname() %></h1>
    <%
      } else {
    %>
      <h1>Welcome User</h1>
    <%
      }
    %>

    <a href="view">View Profile</a>
    <a href="edit">Edit Profile</a>
    <a href="logout">Logout</a>
  </div>
</body>
</html>
