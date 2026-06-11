<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta name="description" content="PGC-GYM – Your online fitness tracking platform. Log workouts, track progress, and achieve your health goals." />
  <title>PGC-GYM | Online Fitness Tracker</title>
  <link rel="stylesheet" href="css/style.css" />
</head>
<body>

  <!-- ===== Navigation ===== -->
  <div class="menu">
    <div class="container flex">
      <div class="logo"><h2>PGC-GYM</h2></div>
      <ul class="nav">
        <li class="nav-item"><a href="#">Home</a></li>
        <li class="nav-item"><a href="#why-us">Features</a></li>
        <li class="nav-item"><a href="#trainers">Trainers</a></li>
        <li class="nav-item"><a href="#discount">Pricing</a></li>
        <c:choose>
          <c:when test="${not empty sessionScope.user}">
            <li class="nav-item"><a href="dashboard" style="color: var(--primary)">Dashboard</a></li>
          </c:when>
          <c:otherwise>
            <li class="nav-item"><a href="login.jsp">Login</a></li>
          </c:otherwise>
        </c:choose>
      </ul>
      <c:choose>
        <c:when test="${not empty sessionScope.user}">
          <a href="dashboard" class="btn">Go to Dashboard →</a>
        </c:when>
        <c:otherwise>
          <a href="register.jsp" class="btn">Get Started Free</a>
        </c:otherwise>
      </c:choose>
    </div>
  </div>

  <!-- ===== Hero ===== -->
  <header class="header">
    <div class="container flex">
      <div class="text">
        <h1>Track Your <span>Fitness</span><br/>Journey Daily</h1>
        <p>Log workouts, monitor calories, track steps and heart rate — all in one place. Start your transformation today.</p>
        <a href="register.jsp" class="btn">Start for Free →</a>
        <a href="#why-us" class="btn btn-outline" style="margin-left: 12px;">Learn More</a>
      </div>
      <div class="visual">
        <img src="https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=800&auto=format&fit=crop&q=80" alt="Person working out at gym" />
      </div>
    </div>
  </header>

  <!-- ===== Stats Banner ===== -->
  <div class="container" style="margin-top: -1px;">
    <div class="stats-banner">
      <div class="stat-item"><div class="number">10K+</div><div class="label">Active Users</div></div>
      <div class="stat-item"><div class="number">500K+</div><div class="label">Sessions Logged</div></div>
      <div class="stat-item"><div class="number">98%</div><div class="label">Goal Achievement</div></div>
      <div class="stat-item"><div class="number">24/7</div><div class="label">Access Anytime</div></div>
    </div>
  </div>

  <!-- ===== Why Us ===== -->
  <section class="section" id="why-us">
    <div class="container flex">
      <div style="flex: 1; min-width: 300px;">
        <p style="color: var(--primary); font-size: 0.8rem; font-weight: 700; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 12px;">WHY CHOOSE US</p>
        <h2 class="section-title">Everything You Need<br/><span>to Stay Fit</span></h2>
        <p class="section-subtitle">Our platform gives you powerful tools to track every aspect of your fitness journey with precision and ease.</p>
        <ul class="features-list">
          <li class="feature-item">
            <div class="feature-icon">🏃</div>
            <div>
              <h3>Live Workout Tracking</h3>
              <p>Log any exercise type — running, cycling, yoga, or weightlifting with detailed stats.</p>
            </div>
          </li>
          <li class="feature-item">
            <div class="feature-icon">📊</div>
            <div>
              <h3>Progress Analytics</h3>
              <p>Visualize your calories burned, steps taken, and heart rate trends over time.</p>
            </div>
          </li>
          <li class="feature-item">
            <div class="feature-icon">🎯</div>
            <div>
              <h3>Personalized Goals</h3>
              <p>Set custom fitness targets and get notified when you're on track to achieve them.</p>
            </div>
          </li>
          <li class="feature-item">
            <div class="feature-icon">💬</div>
            <div>
              <h3>Community & Blogs</h3>
              <p>Stay motivated with expert fitness blogs and an active user community.</p>
            </div>
          </li>
        </ul>
      </div>
      <div class="visual" style="flex: 1; min-width: 280px; max-width: 480px;">
        <img src="https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=700&auto=format&fit=crop&q=80" alt="Fitness tracking on phone" style="border-radius: 16px; border: 1px solid rgba(0,255,204,0.15);" />
      </div>
    </div>
  </section>

  <!-- ===== Trainers ===== -->
  <section class="section" id="trainers" style="background: var(--bg-2);">
    <div class="container">
      <div style="text-align: center; margin-bottom: 12px;">
        <p style="color: var(--primary); font-size: 0.8rem; font-weight: 700; letter-spacing: 2px; text-transform: uppercase;">OUR EXPERTS</p>
      </div>
      <h2 class="section-title" style="text-align: center;">Professional <span>Trainers</span></h2>
      <p class="section-subtitle" style="text-align: center; margin-left: auto; margin-right: auto;">Work with certified fitness coaches who guide your journey to peak performance.</p>
      <div class="trainer-grid">
        <div class="trainer-card glass-card">
          <img src="https://images.unsplash.com/photo-1567013127542-490d757e51cd?w=400&auto=format&fit=crop&q=80" alt="Trainer Alan" />
          <h3>Alan Smith</h3>
          <p>Certified personal trainer with 10+ years of experience in strength conditioning.</p>
          <span class="specialty">💪 Strength Training</span>
        </div>
        <div class="trainer-card glass-card">
          <img src="https://images.unsplash.com/photo-1605296867424-35fc25c9212a?w=400&auto=format&fit=crop&q=80" alt="Trainer Sarah" />
          <h3>Sarah Johnson</h3>
          <p>Yoga and mindfulness expert helping clients build flexibility and mental clarity.</p>
          <span class="specialty">🧘 Yoga & Mindfulness</span>
        </div>
        <div class="trainer-card glass-card">
          <img src="https://images.unsplash.com/photo-1594381898411-846e7d193883?w=400&auto=format&fit=crop&q=80" alt="Trainer Mike" />
          <h3>Mike Torres</h3>
          <p>Marathon runner and endurance coach. Specializes in HIIT and cardio programs.</p>
          <span class="specialty">🏃 Cardio & HIIT</span>
        </div>
      </div>
    </div>
  </section>

  <!-- ===== CTA / Discount ===== -->
  <section class="section" id="discount">
    <div class="container flex">
      <div class="visual" style="flex: 1; min-width: 280px; max-width: 480px;">
        <img src="https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=700&auto=format&fit=crop&q=80" alt="Fitness classes" style="border-radius: 16px;" />
      </div>
      <div class="text" style="flex: 1; min-width: 280px; max-width: 520px; padding: 0 0 0 40px;">
        <p style="color: var(--primary); font-size: 0.8rem; font-weight: 700; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 12px;">LIMITED OFFER</p>
        <h2 class="section-title">Join This Summer &<br/><span>Get 3 Months Free</span></h2>
        <p style="color: var(--text-muted); margin-bottom: 32px;">Sign up today and get unlimited access to workout tracking, expert trainer blogs, and personalized goal setting — free for your first 3 months.</p>
        <a href="register.jsp" class="btn">Claim Your Free Trial →</a>
      </div>
    </div>
  </section>

  <!-- ===== Footer ===== -->
  <footer class="footer">
    <div class="container">
      <p>© 2024 <span>PGC-GYM</span>. Built by Rajeev Singh. All rights reserved.</p>
    </div>
  </footer>

  <script src="js/script.js"></script>
</body>
</html>
