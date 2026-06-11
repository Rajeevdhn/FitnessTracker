<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Dashboard | PGC-GYM Fitness Tracker</title>
  <link rel="stylesheet" href="css/style.css" />
</head>
<body>

  <!-- ===== Navbar ===== -->
  <div class="menu">
    <div class="container flex">
      <div class="logo"><a href="index.jsp"><h2>PGC-GYM</h2></a></div>
      <ul class="nav">
        <li class="nav-item"><a href="dashboard">Dashboard</a></li>
        <li class="nav-item"><a href="index.jsp">Home</a></li>
        <li class="nav-item">
          <a href="logout" style="color: #ff7070;">Logout</a>
        </li>
      </ul>
      <a href="logout" class="btn btn-outline" style="font-size: 0.85rem; padding: 8px 20px;">Sign Out</a>
    </div>
  </div>

  <!-- ===== Dashboard ===== -->
  <div class="container dashboard-wrapper">

    <!-- Page Header -->
    <div class="page-header">
      <h1>Hello, <span>${sessionScope.user.name}</span> 👋</h1>
      <p>Here's your fitness overview. Keep pushing towards your goals!</p>
    </div>

    <%-- Calculate totals from sessions --%>
    <c:set var="totalCalories" value="0" />
    <c:set var="totalDuration" value="0" />
    <c:set var="totalSteps" value="0" />
    <c:forEach var="s" items="${sessions}">
      <c:set var="totalCalories" value="${totalCalories + s.caloriesBurned}" />
      <c:set var="totalDuration" value="${totalDuration + s.duration}" />
      <c:set var="totalSteps" value="${totalSteps + s.stepsCount}" />
    </c:forEach>

    <!-- Quick Stats Row -->
    <div class="stats-grid mb">
      <div class="glass-card stat-card">
        <div class="stat-icon">🔥</div>
        <div class="stat-val"><fmt:formatNumber value="${totalCalories}" maxFractionDigits="0"/></div>
        <div class="stat-label">Total Calories</div>
      </div>
      <div class="glass-card stat-card">
        <div class="stat-icon">⏱️</div>
        <div class="stat-val">${totalDuration}</div>
        <div class="stat-label">Minutes Active</div>
      </div>
      <div class="glass-card stat-card">
        <div class="stat-icon">👟</div>
        <div class="stat-val"><fmt:formatNumber value="${totalSteps}" groupingUsed="true"/></div>
        <div class="stat-label">Total Steps</div>
      </div>
    </div>

    <!-- Main Grid -->
    <div class="dashboard-grid">

      <!-- LEFT: Profile Sidebar -->
      <div>
        <div class="glass-card">
          <div class="profile-section">
            <h3>Your Profile</h3>
            <c:choose>
              <c:when test="${not empty profile}">
                <div class="profile-info">
                  <div class="profile-row">
                    <span class="key">Height</span>
                    <span class="val">${profile.height} cm</span>
                  </div>
                  <div class="profile-row">
                    <span class="key">Weight</span>
                    <span class="val">${profile.weight} kg</span>
                  </div>
                  <c:if test="${profile.height > 0 and profile.weight > 0}">
                    <c:set var="heightM" value="${profile.height / 100}" />
                    <c:set var="bmi" value="${profile.weight / (heightM * heightM)}" />
                    <div class="profile-row">
                      <span class="key">BMI</span>
                      <span class="val"><fmt:formatNumber value="${bmi}" maxFractionDigits="1"/></span>
                    </div>
                  </c:if>
                  <div class="profile-row">
                    <span class="key">Activity</span>
                    <span class="badge">${profile.activityLevel}</span>
                  </div>
                  <div class="profile-row">
                    <span class="key">Goal</span>
                    <span class="val" style="font-size: 0.85rem;">${profile.goal}</span>
                  </div>
                </div>
              </c:when>
              <c:otherwise>
                <p style="color: var(--text-muted); font-size: 0.875rem; margin-bottom: 20px;">Set up your profile to get personalized insights.</p>
              </c:otherwise>
            </c:choose>
          </div>

          <hr class="section-divider" />

          <!-- Edit Profile Form -->
          <div class="profile-section">
            <h3>Update Profile</h3>
            <form action="profile" method="post" id="profile-form">
              <div class="form-group">
                <label>Height (cm)</label>
                <input type="number" step="0.1" name="height" class="form-control" value="${profile.height}" placeholder="e.g. 175" required />
              </div>
              <div class="form-group">
                <label>Weight (kg)</label>
                <input type="number" step="0.1" name="weight" class="form-control" value="${profile.weight}" placeholder="e.g. 70" required />
              </div>
              <div class="form-group">
                <label>Fitness Goal</label>
                <input type="text" name="goal" class="form-control" value="${profile.goal}" placeholder="e.g. Lose 5kg" required />
              </div>
              <div class="form-group">
                <label>Activity Level</label>
                <select name="activityLevel" class="form-control">
                  <option value="Sedentary" ${profile.activityLevel == 'Sedentary' ? 'selected' : ''}>Sedentary</option>
                  <option value="Lightly Active" ${profile.activityLevel == 'Lightly Active' ? 'selected' : ''}>Lightly Active</option>
                  <option value="Active" ${profile.activityLevel == 'Active' ? 'selected' : ''}>Active</option>
                  <option value="Very Active" ${profile.activityLevel == 'Very Active' ? 'selected' : ''}>Very Active</option>
                </select>
              </div>
              <button type="submit" class="btn" style="width: 100%; justify-content: center;">Save Profile</button>
            </form>
          </div>
        </div>
      </div>

      <!-- RIGHT: Log + History -->
      <div>

        <!-- Log New Workout -->
        <div class="glass-card mb">
          <h3 style="font-size: 1rem; font-weight: 700; margin-bottom: 20px; color: var(--primary);">⚡ Log New Workout</h3>
          <form action="logSession" method="post" id="session-form">
            <div class="workout-form-grid">
              <div class="form-group">
                <label>Date</label>
                <input type="date" name="date" id="workout-date" class="form-control" required />
              </div>
              <div class="form-group">
                <label>Activity Type</label>
                <select name="trackingType" class="form-control">
                  <option value="Running">🏃 Running</option>
                  <option value="Walking">🚶 Walking</option>
                  <option value="Cycling">🚴 Cycling</option>
                  <option value="Weightlifting">🏋️ Weightlifting</option>
                  <option value="Yoga">🧘 Yoga</option>
                  <option value="Swimming">🏊 Swimming</option>
                  <option value="HIIT">⚡ HIIT</option>
                </select>
              </div>
              <div class="form-group">
                <label>Duration (minutes)</label>
                <input type="number" name="duration" class="form-control" placeholder="e.g. 45" min="1" required />
              </div>
              <div class="form-group">
                <label>Calories Burned</label>
                <input type="number" step="0.1" name="caloriesBurned" class="form-control" placeholder="e.g. 350" min="1" required />
              </div>
              <div class="form-group">
                <label>Steps (optional)</label>
                <input type="number" name="stepsCount" class="form-control" placeholder="e.g. 8000" min="0" />
              </div>
              <div class="form-group">
                <label>Avg Heart Rate (optional)</label>
                <input type="number" name="heartRateAvg" class="form-control" placeholder="e.g. 140 bpm" min="0" />
              </div>
              <div class="form-group full-width">
                <button type="submit" class="btn" style="width: 100%; justify-content: center;">Log This Workout ✓</button>
              </div>
            </div>
          </form>
        </div>

        <!-- Workout History -->
        <div class="glass-card">
          <h3 style="font-size: 1rem; font-weight: 700; margin-bottom: 20px; color: var(--primary);">📋 Workout History</h3>
          <c:choose>
            <c:when test="${not empty sessions}">
              <div class="table-wrapper">
                <table class="table">
                  <thead>
                    <tr>
                      <th>Date</th>
                      <th>Type</th>
                      <th>Duration</th>
                      <th>Calories</th>
                      <th>Steps</th>
                      <th>Heart Rate</th>
                    </tr>
                  </thead>
                  <tbody>
                    <c:forEach var="session" items="${sessions}">
                      <tr>
                        <td>${session.date}</td>
                        <td><span class="type-badge">${session.trackingType}</span></td>
                        <td>${session.duration} min</td>
                        <td>🔥 <fmt:formatNumber value="${session.caloriesBurned}" maxFractionDigits="0"/> kcal</td>
                        <td>
                          <c:choose>
                            <c:when test="${session.stepsCount > 0}">${session.stepsCount}</c:when>
                            <c:otherwise><span style="color: var(--text-muted)">—</span></c:otherwise>
                          </c:choose>
                        </td>
                        <td>
                          <c:choose>
                            <c:when test="${session.heartRateAvg > 0}">${session.heartRateAvg} bpm</c:when>
                            <c:otherwise><span style="color: var(--text-muted)">—</span></c:otherwise>
                          </c:choose>
                        </td>
                      </tr>
                    </c:forEach>
                  </tbody>
                </table>
              </div>
            </c:when>
            <c:otherwise>
              <div class="empty-state">
                <div class="icon">🏋️</div>
                <p>No workouts logged yet. Log your first session above to get started!</p>
              </div>
            </c:otherwise>
          </c:choose>
        </div>

      </div>
    </div>
  </div>

  <!-- Footer -->
  <footer class="footer">
    <div class="container">
      <p>© 2024 <span>PGC-GYM</span> · Built by Rajeev Singh</p>
    </div>
  </footer>

  <script src="js/script.js"></script>
</body>
</html>
