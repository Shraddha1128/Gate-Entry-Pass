
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String error = (String) request.getAttribute("error");

    if (error != null) {
%>

<style>
    .error-alert {
        background: #fff0f0;
        border: 1px solid #ffcaca;
        border-left: 4px solid #dc3545;
        padding: 14px;
        border-radius: 10px;
        margin: 12px 0 18px;
        font-family: 'Poppins', sans-serif;
        text-align: center;
    }

    .error-message {
        color: #b02a37;
        font-size: 12px;
        font-weight: 500;
        margin-bottom: 8px;
    }

    .retry-link {
        display: inline-block;
        color: #087e8b;
        font-size: 12px;
        font-weight: 600;
        text-decoration: none;
        transition: 0.3s;
    }

    .retry-link:hover {
        color: #065f6b;
        text-decoration: underline;
    }

    .error-icon {
        color: #dc3545;
        font-size: 19px;
        margin-right: 5px;
    }
</style>

<div class="error-alert" role="alert">

    <div class="error-message">
        <span class="error-icon">⚠</span>
        <%= error %>
    </div>

    <a href="login.html" class="retry-link">
        ← Back to Login & Try Again
    </a>

</div>

<%
    }
%>
