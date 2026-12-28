
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String username = (String) session.getAttribute("name");

    if (username == null) {
        username = "Security Guard";
    }

    Integer totalVisitors = (Integer) request.getAttribute("totalCount");

    if (totalVisitors == null) {
        totalVisitors = 0;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Security Dashboard | Gate Pass</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: #f1f6fb;
            color: #142b45;
            margin: 0;
        }

        .navbar {
            background: #092746;
            padding: 14px 4%;
        }

        .navbar-brand {
            color: white;
            font-weight: 700;
            font-size: 21px;
        }

        .navbar-brand:hover {
            color: #19b5c5;
        }

        .user-info {
            color: white;
            font-size: 14px;
        }

        .dashboard-container {
            padding: 35px 4%;
        }

        .welcome-section h2 {
            font-weight: 700;
            color: #092746;
        }

        .welcome-section p {
            color: #8190a3;
            font-size: 14px;
        }

        .stat-card {
            background: white;
            padding: 23px;
            border-radius: 15px;
            box-shadow: 0 5px 20px #09274610;
            height: 100%;
            transition: 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-4px);
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            background: #e0f3f7;
            color: #087e8b;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
            margin-bottom: 15px;
        }

        .stat-card h3 {
            font-size: 27px;
            font-weight: 700;
            color: #092746;
            margin-bottom: 5px;
        }

        .stat-card p {
            color: #8190a3;
            font-size: 13px;
            margin: 0;
        }

        .section-title {
            color: #092746;
            font-size: 19px;
            font-weight: 700;
        }

        .action-card {
            background: white;
            padding: 23px;
            border-radius: 15px;
            box-shadow: 0 5px 20px #09274610;
            height: 100%;
            transition: 0.3s;
        }

        .action-card:hover {
            transform: translateY(-4px);
        }

        .action-icon {
            font-size: 30px;
            color: #087e8b;
            margin-bottom: 12px;
        }

        .action-card h5 {
            font-size: 16px;
            font-weight: 600;
            color: #092746;
        }

        .action-card p {
            font-size: 13px;
            color: #8190a3;
        }

        .action-btn {
            background: #087e8b;
            color: white;
            border: none;
            padding: 9px 17px;
            border-radius: 8px;
            font-size: 13px;
            text-decoration: none;
            display: inline-block;
        }

        .action-btn:hover {
            background: #065f6b;
            color: white;
        }

        footer {
            background: #092746;
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 35px;
            font-size: 12px;
        }

        @media(max-width: 576px) {
            .dashboard-container {
                padding: 25px 5%;
            }
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg">
    <div class="container-fluid">

        <a class="navbar-brand text-decoration-none" href="#">
            🛡 Gate Pass
            <small class="d-block fw-normal" style="font-size:11px;">
                Security Panel
            </small>
        </a>

        <div class="user-info">
            Welcome, <strong><%= username %></strong>
            <a href="<%= request.getContextPath() %>/Logout"
               class="btn btn-sm btn-outline-light ms-3">
                Logout
            </a>
        </div>

    </div>
</nav>


<!-- Dashboard -->
<div class="dashboard-container">

    <!-- Welcome -->
    <div class="welcome-section mb-4">
        <h2>Security Dashboard</h2>
        <p>Manage visitor registration, approvals and entry/exit records.</p>
    </div>


    <!-- Statistics -->
    <div class="row g-4 mb-5">

        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon">👥</div>
                <h3><%=totalVisitors%></h3>
                <p>Total Registered Visitors</p>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon">📅</div>
                <h3>${todayVisitors}</h3>
                <p>Expected Today</p>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon">⏳</div>
                <h3>${pendingRequests}</h3>
                <p>Pending Requests</p>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon">✅</div>
                <h3>${approvedRequests}</h3>
                <p>Approved Requests</p>
            </div>
        </div>

    </div>


    <!-- Quick Actions -->
    <h4 class="section-title mb-3">Visitor Management</h4>

    <div class="row g-4">

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">👤</div>
                <h5>Register Visitor</h5>
                <p>Register a new walk-in visitor at the gate.</p>
                <a href="<%= request.getContextPath() %>/security/registerVisitor.jsp"
                   class="action-btn">
                    Register Now →
                </a>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">📋</div>
                <h5>Approved Visitors</h5>
                <p>View visitors who have permission to enter.</p>
                <a href="<%= request.getContextPath() %>/ApprovedVisitors"
                   class="action-btn">
                    View Visitors →
                </a>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">🚪</div>
                <h5>Currently Inside</h5>
                <p>View visitors who have entered but not exited.</p>
                <a href="<%= request.getContextPath() %>/InsideVisitors"
                   class="action-btn">
                    View Inside →
                </a>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">📊</div>
                <h5>Visitor History</h5>
                <p>View previous visitor entry and exit records.</p>
                <a href="<%= request.getContextPath() %>/VisitorHistory"
                   class="action-btn">
                    View History →
                </a>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
            <div class="action-card">
                <div class="action-icon">⏳</div>
                <h5>Pending Requests</h5>
                <p>Check visitor requests waiting for approval.</p>
                <a href="<%= request.getContextPath() %>/PendingVisitors"
                   class="action-btn">
                    View Requests →
                </a>
            </div>
        </div>

    </div>

</div>


<footer>
    🛡 Your Safety, Our Priority | © 2026 Gate Pass Management System
</footer>

</body>
</html>
