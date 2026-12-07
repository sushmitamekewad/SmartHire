
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>SmartHire | Recruiter Registration</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f2f5fa;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .container {
            background: white;
            width: 400px;
            max-width: 92%;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 5px 25px #00000012;
        }
        h2 { color: #243b64; text-align: center; }
        p { text-align: center; color: #777; }
        input {
            width: 100%;
            padding: 12px;
            margin: 9px 0;
            border: 1px solid #ddd;
            border-radius: 6px;
        }
        button {
            width: 100%;
            padding: 13px;
            margin-top: 12px;
            background: #3156a3;
            color: white;
            border: 0;
            border-radius: 6px;
            cursor: pointer;
        }
        .error { color: #d32f2f; text-align: center; }
        .login { margin-top: 18px; }
    </style>
</head>
<body>
<div class="container">
    <h2>Create Recruiter Account</h2>
    <p>Join SmartHire to manage your hiring process</p>

    <% if (request.getAttribute("error") != null) { %>
        <p class="error">${error}</p>
    <% } %>

    <form action="${pageContext.request.contextPath}/register" method="post">
        <input type="text" name="fullName"
               placeholder="Full Name" required>

        <input type="email" name="email"
               placeholder="Email Address" required>

        <input type="text" name="companyName"
               placeholder="Company Name">

        <input type="password" name="password"
               placeholder="Password" required minlength="6">

        <button type="submit">Create Account</button>
    </form>

    <p class="login">
        Already registered?
        <a href="${pageContext.request.contextPath}/login">Login</a>
    </p>
</div>
</body>
</html>
