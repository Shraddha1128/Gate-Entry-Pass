
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String success = (String) session.getAttribute("success");
    String error = (String) request.getAttribute("error");

    session.removeAttribute("success");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Register Visitors | GatePass</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>
* {
    box-sizing: border-box;
}

body {
    font-family: 'Poppins', sans-serif;
    background: #f1f6fb;
    min-height: 100vh;
    color: #142b45;
}

.navbar {
    background: #092746;
    padding: 14px 35px;
}

.navbar-brand {
    color: white;
    font-size: 21px;
    font-weight: 700;
}

.navbar-brand:hover {
    color: #19b5c5;
}

.back-link {
    color: white;
    text-decoration: none;
    font-size: 13px;
}

.back-link:hover {
    color: #19b5c5;
}

.container-box {
    max-width: 850px;
    margin: 35px auto;
    padding: 0 15px;
}

.form-card {
    background: white;
    padding: 30px 35px;
    border-radius: 15px;
    box-shadow: 0 5px 25px rgba(9,39,70,0.07);
}

.heading {
    color: #092746;
    font-weight: 700;
}

.subtitle {
    color: #8190a3;
    font-size: 13px;
    margin-bottom: 22px;
}

.section-title {
    color: #092746;
    font-size: 15px;
    font-weight: 600;
    margin: 23px 0 16px;
    padding-bottom: 9px;
    border-bottom: 1px solid #e2e8f0;
}

.form-label {
    font-size: 13px;
    font-weight: 500;
    color: #334155;
}

.form-control, .form-select {
    padding: 10px 12px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    font-size: 13px;
}

.form-control:focus, .form-select:focus {
    border-color: #19b5c5;
    box-shadow: 0 0 0 3px rgba(25,181,197,0.12);
}

.visitor-box {
    background: #f8fafc;
    border: 1px solid #e2e8f0;
    border-radius: 10px;
    padding: 14px;
    margin-bottom: 12px;
}

.visitor-heading {
    font-size: 13px;
    font-weight: 600;
    color: #334155;
}

.btn-add {
    background: #e8f7f9;
    color: #087e8b;
    border: 1px dashed #19b5c5;
    border-radius: 8px;
    padding: 10px;
    font-size: 13px;
    font-weight: 500;
}

.btn-add:hover {
    background: #d4f0f3;
    color: #065f6b;
}

.btn-remove {
    color: #dc2626;
    background: #fee2e2;
    border: none;
    border-radius: 7px;
    padding: 6px 10px;
    font-size: 12px;
}

.btn-register {
    background: #087e8b;
    color: white;
    padding: 10px 23px;
    border-radius: 8px;
    border: none;
    font-size: 13px;
    font-weight: 500;
}

.btn-register:hover {
    background: #065f6b;
    color: white;
}

.visitor-count {
    background: #e8f7f9;
    color: #087e8b;
    padding: 11px 14px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 600;
    margin-top: 14px;
}

@media(max-width:576px) {
    .form-card {
        padding: 22px;
    }

    .navbar {
        padding: 14px;
    }
}
</style>
</head>

<body>

<nav class="navbar">
    <div class="container-fluid">
        <a class="navbar-brand text-decoration-none" href="#">
            🛡 GatePass
        </a>

        <a href="<%= request.getContextPath() %>/securitydashbaord.jsp"
           class="back-link">
            ← Back to Dashboard
        </a>
    </div>
</nav>

<div class="container-box">

    <div class="form-card">

        <h3 class="heading">Visitor Registration</h3>

        <p class="subtitle">
            Register a new visitor or an entire group at the security gate.
        </p>

        <% if (success != null) { %>
            <div class="alert alert-success">
                <%= success %>
            </div>
        <% } %>

        <% if (error != null) { %>
            <div class="alert alert-danger">
                <%= error %>
            </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/RegisterVisitor"
              method="post" id="visitorForm">

            <h6 class="section-title">Contact Information</h6>

            <div class="row g-3">

                <div class="col-md-6">
                    <label class="form-label">Mobile Number *</label>
                    <input type="tel" name="mobile"
                        class="form-control"
                        placeholder="Enter contact number"
                        maxlength="15" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Email Address</label>
                    <input type="email" name="email"
                        class="form-control"
                        placeholder="Enter email address"
                        maxlength="100">
                </div>

                <div class="col-12">
                    <label class="form-label">Address</label>
                    <textarea name="address"
                        class="form-control"
                        rows="2"
                        maxlength="255"
                        placeholder="Enter visitor address"></textarea>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Person to Meet *</label>
                    <input type="text" name="persontomeet"
                        class="form-control"
                        placeholder="Enter resident name"
                        maxlength="100" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Flat Number *</label>
                    <input type="text" name="flatnumber"
                        class="form-control"
                        placeholder="Enter flat number"
                        maxlength="30" required>
                </div>

            </div>

            <h6 class="section-title">Visitor Details</h6>

            <p class="text-muted" style="font-size:13px;">
                Add the names of all people arriving together.
            </p>

            <div id="visitorContainer">

                <div class="visitor-box">
                    <div class="d-flex justify-content-between mb-2">
                        <span class="visitor-heading">Visitor 1</span>
                        <span class="badge bg-primary">Primary Visitor</span>
                    </div>

                    <input type="text"
                        name="visitorname"
                        class="form-control"
                        placeholder="Enter visitor name"
                        maxlength="100"
                        required>
                </div>

            </div>

            <button type="button" class="btn btn-add w-100"
                onclick="addVisitor()">
                + Add Another Visitor
            </button>

            <div class="visitor-count">
                Total Visitors: <span id="visitorCount">1</span>
            </div>

            <h6 class="section-title">Visit Information</h6>

            <div class="row g-3">

                <div class="col-md-6">
                    <label class="form-label">Visitor Type *</label>
                    <select name="visitortype"
                        class="form-select" required>

                        <option value="">Select visitor type</option>
                        <option value="Guest">Guest</option>
                        <option value="Delivery">Delivery</option>
                        <option value="Service">Service Provider</option>
                        <option value="Maintenance">Maintenance</option>
                        <option value="Other">Other</option>

                    </select>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Purpose of Visit *</label>
                    <select name="purpose"
                        class="form-select" required>

                        <option value="">Select purpose</option>
                        <option value="Personal Meeting">Personal Meeting</option>
                        <option value="Official Meeting">Official Meeting</option>
                        <option value="Delivery">Delivery</option>
                        <option value="Maintenance Work">Maintenance Work</option>
                        <option value="Guest Visit">Guest Visit</option>
                        <option value="Other">Other</option>

                    </select>
                </div>

                <div class="col-12">
                    <label class="form-label">Vehicle Number</label>
                    <input type="text" name="vehiclenumber"
                        class="form-control"
                        placeholder="Enter vehicle number (if applicable)"
                        maxlength="50">
                </div>

            </div>

            <div class="d-flex justify-content-end gap-3 mt-4">

                <button type="reset"
                    class="btn btn-outline-secondary"
                    onclick="resetVisitorFields()">
                    Clear
                </button>

                <button type="submit" class="btn btn-register">
                    Register All Visitors →
                </button>

            </div>

        </form>

    </div>

</div>

<script>

let visitorNumber = 1;

function addVisitor() {

    visitorNumber++;

    const container = document.getElementById("visitorContainer");

    const visitorBox = document.createElement("div");

    visitorBox.className = "visitor-box";

    visitorBox.innerHTML = `
        <div class="d-flex justify-content-between align-items-center mb-2">
            <span class="visitor-heading">Visitor ${visitorNumber}</span>
            <button type="button" class="btn-remove"
                onclick="removeVisitor(this)">Remove</button>
        </div>

        <input type="text" name="visitorname"
            class="form-control"
            placeholder="Enter visitor name"
            maxlength="100" required>
    `;

    container.appendChild(visitorBox);
    updateVisitorCount();
}

function removeVisitor(button) {

    button.closest(".visitor-box").remove();

    const boxes = document.querySelectorAll(".visitor-box");

    boxes.forEach((box, index) => {
        box.querySelector(".visitor-heading").textContent =
            "Visitor " + (index + 1);
    });

    visitorNumber = boxes.length;
    updateVisitorCount();
}

function updateVisitorCount() {

    document.getElementById("visitorCount").textContent =
        document.querySelectorAll(".visitor-box").length;
}

function resetVisitorFields() {

    setTimeout(() => {

        visitorNumber = 1;

        document.getElementById("visitorContainer").innerHTML = `
            <div class="visitor-box">
                <div class="d-flex justify-content-between mb-2">
                    <span class="visitor-heading">Visitor 1</span>
                    <span class="badge bg-primary">Primary Visitor</span>
                </div>

                <input type="text" name="visitorname"
                    class="form-control"
                    placeholder="Enter visitor name"
                    maxlength="100" required>
            </div>
        `;

        updateVisitorCount();

    }, 0);
}

</script>

</body>
</html>
