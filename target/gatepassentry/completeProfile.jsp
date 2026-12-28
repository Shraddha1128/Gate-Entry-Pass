<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // Only reachable through /CompleteProfile (the servlet sets "resident")
    if (request.getAttribute("resident") == null) {
        response.sendRedirect(request.getContextPath() + "/CompleteProfile");
        return;
    }
    Object done = session.getAttribute("profileComplete");
    boolean editing = Boolean.TRUE.equals(done);
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Complete Your Profile | Gate Pass</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
* { box-sizing: border-box; }
body { font-family:'Poppins',sans-serif; background:#f1f6fb; color:#142b45; margin:0; }
.navbar { background:#092746; padding:14px 4%; }
.navbar-brand { color:#fff; font-weight:700; font-size:21px; }
.navbar-brand:hover { color:#19b5c5; }
.profile-wrap { max-width:720px; margin:35px auto; padding:0 15px; }
.profile-card { background:#fff; border-radius:20px; padding:34px 38px; box-shadow:0 10px 35px #09274615; }
.profile-card h2 { font-weight:700; color:#092746; font-size:24px; margin-bottom:4px; }
.lead-text { color:#8190a3; font-size:13px; margin-bottom:22px; }
.section-label { color:#087e8b; font-weight:600; font-size:14px; margin:22px 0 10px; }
.form-label { font-weight:600; font-size:13px; margin-bottom:4px; }
.form-control { padding:10px 12px; border-radius:9px; border:1px solid #dce4ed; font-size:14px; }
.form-control:focus { border-color:#087e8b; box-shadow:0 0 0 3px #087e8b20; }
.form-control[readonly] { background:#f4f8fc; }
.hint { color:#8190a3; font-size:12px; margin-top:3px; }
.save-btn { background:#087e8b; color:#fff; border:none; padding:11px 30px; border-radius:30px; font-weight:600; }
.save-btn:hover { background:#065f6b; color:#fff; }
footer { background:#092746; color:#fff; text-align:center; padding:15px; font-size:12px; }
@media (max-width:576px) { .profile-card { padding:24px 20px; } }
</style>
</head>

<body>

<nav class="navbar">
    <span class="navbar-brand">
        🛡 Gate Pass
        <small class="d-block fw-normal" style="font-size:11px;">Resident Panel</small>
    </span>
    <a href="${pageContext.request.contextPath}/Logout" class="btn btn-sm btn-outline-light">Logout</a>
</nav>

<div class="profile-wrap">
  <div class="profile-card">

    <h2><%= editing ? "Edit your profile" : "Complete your profile" %></h2>
    <p class="lead-text">
        <%= editing
            ? "Update your details. Changes apply to your visitor approvals right away."
            : "We need a few details before you can approve visitors and use the resident facilities." %>
    </p>

    <c:if test="${not empty error}">
        <div class="alert alert-danger py-2 small"><c:out value="${error}"/></div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/CompleteProfile">

      <div class="section-label">Account</div>
      <div class="row g-3">
        <div class="col-md-6">
          <label class="form-label">Full name</label>
          <input class="form-control" value="<c:out value='${resident.name}'/>" readonly>
        </div>
        <div class="col-md-6">
          <label class="form-label">Email</label>
          <input class="form-control" value="<c:out value='${resident.email}'/>" readonly>
        </div>
      </div>

      <div class="section-label">Home</div>
      <div class="row g-3">
        <div class="col-md-6">
          <label class="form-label" for="flatnumber">Flat number</label>
          <input class="form-control" id="flatnumber" name="flatnumber" required
                 maxlength="20" placeholder="A-101"
                 value="<c:out value='${resident.flatNumber}'/>">
          <div class="hint">Guards use this to send visitors to you.</div>
        </div>
        <div class="col-md-6">
          <label class="form-label" for="familymembers">Family members</label>
          <input class="form-control" type="number" id="familymembers" name="familymembers"
                 min="1" max="20" required placeholder="4"
                 value="<c:out value='${resident.familyMembers}'/>">
        </div>
        <div class="col-md-6">
          <label class="form-label" for="vehiclenumber">Vehicle number (optional)</label>
          <input class="form-control" id="vehiclenumber" name="vehiclenumber"
                 maxlength="20" placeholder="TS09AB1234"
                 value="<c:out value='${resident.vehicleNumber}'/>">
        </div>
      </div>

      <div class="section-label">Contact</div>
      <div class="row g-3">
        <div class="col-md-6">
          <label class="form-label" for="mobile">Mobile number</label>
          <input class="form-control" id="mobile" name="mobile" required
                 inputmode="numeric" pattern="[6-9][0-9]{9}" maxlength="10"
                 title="Enter a 10-digit mobile number" placeholder="9876543210"
                 value="<c:out value='${resident.mobile}'/>">
        </div>
        <div class="col-md-6">
          <label class="form-label" for="emergencycontact">Emergency contact</label>
          <input class="form-control" id="emergencycontact" name="emergencycontact" required
                 inputmode="numeric" pattern="[6-9][0-9]{9}" maxlength="10"
                 title="Enter a 10-digit mobile number" placeholder="9123456780"
                 value="<c:out value='${resident.emergencyContact}'/>">
        </div>
      </div>

      <div class="mt-4 d-flex align-items-center gap-3">
        <button type="submit" class="save-btn">
            <%= editing ? "Save changes" : "Save and continue" %>
        </button>
        <% if (editing) { %>
            <a href="${pageContext.request.contextPath}/ResidentDashboard"
               class="text-secondary small text-decoration-none">Cancel</a>
        <% } %>
      </div>

    </form>
  </div>
</div>

<footer>🛡 Your Safety, Our Priority | © 2026 Gate Pass Management System</footer>

</body>
</html>
