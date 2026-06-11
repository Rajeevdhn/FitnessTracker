<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta name="description" content="Login to PGC-GYM Fitness Tracker and access your personal fitness dashboard." />
  <title>Login | PGC-GYM Fitness Tracker</title>
  <link rel="stylesheet" href="css/style.css" />
</head>
<body>

  <div class="menu">
    <div class="container flex">
      <div class="logo"><a href="index.jsp"><h2>PGC-GYM</h2></a></div>
      <ul class="nav">
        <li class="nav-item"><a href="index.jsp">Home</a></li>
        <li class="nav-item"><a href="register.jsp">Register</a></li>
      </ul>
    </div>
  </div>

  <div class="auth-wrapper">
    <div class="glass-card auth-card">
      <div style="text-align: center; margin-bottom: 24px;">
        <div style="font-size: 2.5rem; margin-bottom: 12px;">🏋️</div>
        <h2>Welcome Back</h2>
        <p class="subtitle">Sign in to your PGC-GYM account</p>
      </div>

      <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">⚠ ${errorMessage}</div>
      </c:if>
      <c:if test="${param.success == 'true'}">
        <div class="alert alert-success">✓ Registration successful! Please log in.</div>
      </c:if>

      <form action="login" method="post" id="login-form">
        <div class="form-group">
          <label for="username">Username</label>
          <input type="text" id="username" name="username" class="form-control" placeholder="Enter your username" required autocomplete="username" />
        </div>
        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password" required autocomplete="current-password" />
        </div>
        <div class="mt">
          <button type="submit" class="btn" style="width: 100%; justify-content: center;">Login to Dashboard →</button>
        </div>
      </form>

      <div class="auth-link">
        Don't have an account? <a href="register.jsp">Create one free</a>
      </div>
    </div>
  </div>

  <script src="js/script.js"></script>
</body>
</html>
