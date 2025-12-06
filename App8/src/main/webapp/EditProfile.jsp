<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Profile</title>

<style>
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
  }

  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
  }

  .edit-container {
    background: #fff;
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
    color: #666;
    margin-bottom: 20px;
    font-size: 16px;
  }

  form {
    display: flex;
    flex-direction: column;
    align-items: center;
  }

  input[type="text"] {
    width: 100%;
    padding: 12px;
    margin: 8px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 15px;
    transition: 0.3s ease;
  }

  input[type="text"]:focus {
    border-color: #667eea;
    box-shadow: 0 0 5px #667eea;
    outline: none;
  }

  input[type="submit"] {
    width: 100%;
    background: linear-gradient(135deg, #667eea, #764ba2);
    color: white;
    border: none;
    padding: 12px;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s ease;
    margin-top: 15px;
  }

  input[type="submit"]:hover {
    background: linear-gradient(135deg, #5a67d8, #6b46c1);
    transform: scale(1.03);
  }

  @media (max-width: 600px) {
    .edit-container {
      padding: 30px 20px;
      border-radius: 15px;
    }

    h1 {
      font-size: 24px;
    }

    input[type="text"] {
      font-size: 14px;
    }
  }
</style>
</head>

<body>
  <div class="edit-container">
    <%
      UserBean ub = (UserBean)application.getAttribute("UserBean");
      String fn = (String)request.getAttribute("fname");
    %>

    <h1>Edit Profile</h1>
    <p>
      <% if(fn != null) { %>
        This session belongs to <strong><%= fn %></strong>
      <% } %>
    </p>

    <form action="update" method="post">
      <input type="text" name="f_name" value="<%= ub.getU_fname() %>" placeholder="First Name" required>
      <input type="text" name="l_name" value="<%= ub.getU_lname() %>" placeholder="Last Name" required>
      <input type="text" name="mail_id" value="<%= ub.getU_mail() %>" placeholder="Email" required>
      <input type="text" name="phone_no" value="<%= ub.getU_phone() %>" placeholder="Phone" required>
      <input type="submit" value="Update Profile">
    </form>
  </div>
</body>
</html>
