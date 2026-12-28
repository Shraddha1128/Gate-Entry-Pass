<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // Only reachable through /ResidentDashboard (the servlet sets "resident" and the counts)
    if (request.getAttribute("resident") == null) {
        response.sendRedirect(request.getContextPath() + "/ResidentDashboard");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Resident Dashboard | Gate Pass</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
* { box-sizing: border-box; }
body { font-family:'Poppins',sans-serif; background:#f1f6fb; color:#142b45; margin:0; }
.navbar { background:#092746; padding:14px 4%; }
.navbar-brand { color:#fff; font-weight:700; font-size:21px; }
.navbar-brand:hover { color:#19b5c5; }
.user-info { color:#fff; font-size:14px; }
.dashboard-container { padding:35px 4%; }
.welcome-section h2 { font-weight:700; color:#092746; }
.welcome-section p { color:#8190a3; font-size:14px; }
.flat-chip { display:inline-block; background:#e0f3f7; color:#087e8b; font-weight:600;
             font-size:13px; padding:6px 14px; border-radius:20px; margin:0 8px 6px 0; }
.stat-card, .action-card { background:#fff; padding:23px; border-radius:15px;
             box-shadow:0 5px 20px #09274610; height:100%; transition:.3s; }
.stat-card:hover, .action-card:hover { transform:translateY(-4px); }
.stat-icon { width:48px; height:48px; border-radius:12px; background:#e0f3f7; color:#087e8b;
             display:flex; align-items:center; justify-content:center; font-size:23px; margin-bottom:15px; }
.stat-card h3 { font-size:27px; font-weight:700; color:#092746; margin-bottom:5px; }
.stat-card p { color:#8190a3; font-size:13px; margin:0; }
.section-title { color:#092746; font-size:19px; font-weight:700; }
.action-icon { font-size:30px; margin-bottom:12px; }
.action-card h5 { font-size:16px; font-weight:600; color:#092746; }
.action-card p { font-size:13px; color:#8190a3; }
.action-btn { background:#087e8b; color:#fff; padding:9px 17px; border-radius:8px;
              font-size:13px; text-decoration:none; display:inline-block; }
.action-btn:hover { background:#065f6b; color:#fff; }
.action-btn.soon { background:#9fb3c4; pointer-events:none; }
.action-btn.soon::after { content:" (coming soon)"; }
footer { background:#092746; color:#fff; text-align:center; padding:15px; margin-top:35px; font-size:12px; }
@media (max-width:576px) { .dashboard-container { padding:25px 5%; } .user-info { font-size:12px; } }
</style>
</head>

<body>

<nav class="navbar">
    <div class="container-fluid">
        <a class="navbar-brand text-decoration-none" href="${pageContext.request.contextPath}/ResidentDashboard">
            🛡 Gate Pass
            <small class="d-block fw-normal" style="font-size:11px;">Resident Panel</small>
        </a>
        <div class="user-info">
            Welcome, <strong><c:out value="${resident.name}"/></strong>
            <a href="${pageContext.request.contextPath}/Logout" class="btn btn-sm btn-outline-light ms-3">Logout</a>
        </div>
    </div>
</nav>

<div class="dashboard-container">

    <div class="welcome-section mb-4">
        <h2>Resident Dashboard</h2>
        <p>Monitor your visitors, manage approvals and keep track of entry records.</p>
        <span class="flat-chip">🏠 Flat <c:out value="${resident.flatNumber}"/></span>
        <span class="flat-chip">👨‍👩‍👧 <c:out value="${resident.familyMembers}"/> family members</span>
        <c:if test="${not empty resident.vehicleNumber}">
            <span class="flat-chip">🚗 <c:out value="${resident.vehicleNumber}"/></span>
        </c:if>
    </div>

    <!-- Statistics -->
    <div class="row g-4 mb-5">
        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card"><div class="stat-icon">👥</div>
                <h3>${totalVisitors}</h3><p>Total Visitors</p></div>
        </div>
        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card"><div class="stat-icon">📅</div>
                <h3>${todayVisitors}</h3><p>Today's Visitors</p></div>
        </div>
        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card"><div class="stat-icon">⏳</div>
                <h3>${pendingRequests}</h3><p>Pending Approvals</p></div>
        </div>
        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card"><div class="stat-icon">✅</div>
                <h3>${approvedRequests}</h3><p>Approved Visitors</p></div>
        </div>
    </div>

    <!-- Facilities -->
    <h4 class="section-title mb-3">Visitor Management</h4>

    <div class="row g-4">

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">👥</div>
                <h5>My Visitors</h5>
                <p>View visitors registered for your flat and their details.</p>
                <a href="${pageContext.request.contextPath}/MyVisitors" class="action-btn soon">View visitors</a>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">✅</div>
                <h5>Visitor Approvals</h5>
                <p>Review visitor requests and approve or reject their entry.</p>
                <a href="${pageContext.request.contextPath}/ResidentApprovals" class="action-btn soon">Manage approvals</a>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">⏳</div>
                <h5>Pending Requests</h5>
                <p>Check visitor requests waiting for your confirmation.</p>
                <a href="${pageContext.request.contextPath}/ResidentPendingVisitors" class="action-btn soon">View requests</a>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">📋</div>
                <h5>Visitor History</h5>
                <p>View your previous visitor records and visit details.</p>
                <a href="${pageContext.request.contextPath}/ResidentVisitorHistory" class="action-btn soon">View history</a>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">🚪</div>
                <h5>Visitors Inside</h5>
                <p>Check visitors who have entered and are currently inside.</p>
                <a href="${pageContext.request.contextPath}/ResidentInsideVisitors" class="action-btn soon">View inside</a>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">👤</div>
                <h5>My Profile</h5>
                <p>View or update your personal details and flat information.</p>
                <a href="${pageContext.request.contextPath}/ResidentProfile" class="action-btn">View profile</a>
            </div>
        </div>

    </div>
</div>

<footer>🛡 Your Safety, Our Priority | © 2026 Gate Pass Management System</footer>

</body>
</html>
