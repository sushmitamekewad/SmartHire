
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>SmartHire | Recruiter Login</title>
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
            margin: 10px 0;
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
        .error { color: #d32f2f; }
        a { color: #3156a3; }
    </style>
</head>
<body>
<div class="container">
    <h2>Welcome Back</h2>
    <p>Login to your SmartHire recruiter account</p>

    <% if (request.getAttribute("error") != null) { %>
        <p class="error">${error}</p>
    <% } %>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <input type="email" name="email"
               placeholder="Email Address" required>

        <input type="password" name="password"
               placeholder="Password" required>

        <button type="submit">Login</button>
    </form>

    <p>
        Don't have an account?
        <a href="${pageContext.request.contextPath}/register">Register</a>
    </p>
</div>
</body>
</html>
