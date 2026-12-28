<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (request.getAttribute("resident") == null) {
        response.sendRedirect(request.getContextPath() + "/ResidentProfile");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<title>My Profile | Gate Pass</title>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
* { box-sizing: border-box; }
body { font-family:"Poppins",sans-serif; background:#f1f6fb; color:#142b45; margin:0; }
.navbar { background:#092746; padding:14px 4%; }
.navbar-brand { color:#fff; font-weight:700; font-size:21px; }
.navbar-brand:hover { color:#19b5c5; }
.wrap { max-width:720px; margin:35px auto; padding:0 15px; }
.card-box { background:#fff; border-radius:20px; padding:34px 38px; box-shadow:0 10px 35px #09274615; }
.card-box h2 { font-weight:700; color:#092746; font-size:24px; margin-bottom:4px; }
.lead-text { color:#8190a3; font-size:13px; margin-bottom:22px; }
.form-label { font-weight:600; font-size:13px; margin-bottom:4px; }
.form-control { padding:10px 12px; border-radius:9px; border:1px solid #dce4ed; font-size:14px; }
.form-control:focus { border-color:#087e8b; box-shadow:0 0 0 3px #087e8b20; }
.btn-main { background:#087e8b; color:#fff; border:none; padding:10px 26px; border-radius:30px; font-weight:600; text-decoration:none; display:inline-block; }
.btn-main:hover { background:#065f6b; color:#fff; }
.detail { display:flex; justify-content:space-between; padding:12px 0; border-bottom:1px solid #edf1f6; font-size:14px; }
.detail:last-child { border-bottom:none; }
.detail span:first-child { color:#8190a3; }
.detail span:last-child { font-weight:600; text-align:right; }
footer { background:#092746; color:#fff; text-align:center; padding:15px; font-size:12px; }
@media (max-width:576px) { .card-box { padding:24px 20px; } }
</style>
</head>
<body>
<nav class="navbar">
    <a class="navbar-brand text-decoration-none" href="${pageContext.request.contextPath}/ResidentDashboard">
        🛡 Gate Pass <small class="d-block fw-normal" style="font-size:11px;">Resident Panel</small>
    </a>
    <a href="${pageContext.request.contextPath}/Logout" class="btn btn-sm btn-outline-light">Logout</a>
</nav>

<div class="wrap">
  <div class="card-box">

    <h2>My profile</h2>
    <p class="lead-text">The details guards and neighbours see for your flat.</p>

    <c:if test="${param.pw == '1'}">
        <div class="alert alert-success py-2 small">Password changed.</div>
    </c:if>

    <div class="detail"><span>Name</span><span><c:out value="${resident.name}"/></span></div>
    <div class="detail"><span>Email</span><span><c:out value="${resident.email}"/></span></div>
    <div class="detail"><span>Flat number</span><span><c:out value="${resident.flatNumber}"/></span></div>
    <div class="detail"><span>Family members</span><span><c:out value="${resident.familyMembers}"/></span></div>
    <div class="detail"><span>Vehicle number</span>
        <span><c:out value="${empty resident.vehicleNumber ? 'Not added' : resident.vehicleNumber}"/></span></div>
    <div class="detail"><span>Mobile</span><span><c:out value="${resident.mobile}"/></span></div>
    <div class="detail"><span>Emergency contact</span><span><c:out value="${resident.emergencyContact}"/></span></div>

    <div class="mt-4 d-flex flex-wrap gap-2">
        <a href="${pageContext.request.contextPath}/CompleteProfile" class="btn-main">Edit profile</a>
        <a href="${pageContext.request.contextPath}/ChangePassword" class="btn btn-outline-secondary rounded-pill px-4">Change password</a>
        <a href="${pageContext.request.contextPath}/ResidentDashboard" class="btn btn-link text-secondary text-decoration-none">Back to dashboard</a>
    </div>

  </div>
</div>

<footer>🛡 Your Safety, Our Priority | © 2026 Gate Pass Management System</footer>
</body>
</html>
