<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta name="description" content="Register at PGC-GYM and start tracking your fitness journey for free." />
  <title>Register | PGC-GYM Fitness Tracker</title>
  <link rel="stylesheet" href="css/style.css" />
</head>
<body>

  <div class="menu">
    <div class="container flex">
      <div class="logo"><a href="index.jsp"><h2>PGC-GYM</h2></a></div>
      <ul class="nav">
        <li class="nav-item"><a href="index.jsp">Home</a></li>
        <li class="nav-item"><a href="login.jsp">Login</a></li>
      </ul>
    </div>
  </div>

  <div class="auth-wrapper">
    <div class="glass-card auth-card" style="max-width: 520px;">
      <div style="text-align: center; margin-bottom: 24px;">
        <div style="font-size: 2.5rem; margin-bottom: 12px;">🚀</div>
        <h2>Join PGC-GYM</h2>
        <p class="subtitle">Create your free account and start tracking today</p>
      </div>

      <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">⚠ ${errorMessage}</div>
      </c:if>

      <form action="register" method="post" id="register-form">
        <div class="form-group">
          <label for="name">Full Name</label>
          <input type="text" id="name" name="name" class="form-control" placeholder="e.g. John Doe" required />
        </div>
        <div class="form-group">
          <label for="username">Username</label>
          <input type="text" id="username" name="username" class="form-control" placeholder="Choose a username" required autocomplete="username" />
        </div>
        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" id="password" name="password" class="form-control" placeholder="Create a strong password" required autocomplete="new-password" />
        </div>
        <div class="form-group">
          <label for="gender">Gender</label>
          <select id="gender" name="gender" class="form-control">
            <option value="Male">Male</option>
            <option value="Female">Female</option>
            <option value="Other">Other / Prefer not to say</option>
          </select>
        </div>
        <div class="form-group">
          <label for="dob">Date of Birth</label>
          <input type="date" id="dob" name="dob" class="form-control" required />
        </div>
        <div class="mt">
          <button type="submit" class="btn" style="width: 100%; justify-content: center;">Create My Account →</button>
        </div>
      </form>

      <div class="auth-link">
        Already have an account? <a href="login.jsp">Sign in here</a>
      </div>
    </div>
  </div>

  <script src="js/script.js"></script>
</body>
</html>
