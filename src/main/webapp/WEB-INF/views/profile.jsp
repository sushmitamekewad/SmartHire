<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>SmartHire | My Profile</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            color: #26334d;
        }

        header {
            background: #243b64;
            color: white;
            padding: 18px 35px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        header h2 {
            margin: 0;
        }

        header a {
            color: white;
            text-decoration: none;
        }

        .container {
            max-width: 750px;
            margin: 40px auto;
            padding: 20px;
        }

        .profile-card {
            background: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 3px 15px #00000012;
            margin-bottom: 25px;
        }

        h1, h2 {
            color: #243b64;
            margin-top: 0;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #ccd3df;
            border-radius: 6px;
            font-size: 15px;
        }

        input:focus {
            outline: none;
            border-color: #3156a3;
        }

        .btn {
            background: #3156a3;
            color: white;
            border: none;
            padding: 13px 22px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
        }

        .btn:hover {
            background: #243b64;
        }

        .message {
            color: green;
            margin-bottom: 15px;
        }

        .error {
            color: red;
            margin-bottom: 15px;
        }

        @media(max-width: 600px) {
            .container {
                margin: 20px auto;
            }

            .profile-card {
                padding: 22px;
            }
        }
    </style>
</head>

<body>

<header>
    <h2>SmartHire</h2>

    <a href="${pageContext.request.contextPath}/dashboard">
        Back to Dashboard
    </a>
</header>

<div class="container">

    <!-- PROFILE INFORMATION -->
    <div class="profile-card">

        <h1>My Profile</h1>
        <p>Manage your recruiter account information.</p>

        <p class="message">${message}</p>
        <p class="error">${error}</p>

        <form action="${pageContext.request.contextPath}/profile/update"
              method="post">

            <div class="form-group">
                <label>Full Name</label>
                <input type="text"
                       name="fullName"
                       value="${recruiter.fullName}"
                       required>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email"
                       name="email"
                       value="${recruiter.email}"
                       required>
            </div>

            <div class="form-group">
                <label>Company Name</label>
                <input type="text"
                       name="companyName"
                       value="${recruiter.companyName}"
                       required>
            </div>

            <button type="submit" class="btn">
                Update Profile
            </button>

        </form>

    </div>

    <!-- CHANGE PASSWORD -->
    <div class="profile-card">

        <h2>Change Password</h2>

        <p>Update your account password securely.</p>

        <p class="message">${passwordMessage}</p>
        <p class="error">${passwordError}</p>

        <form action="${pageContext.request.contextPath}/profile/change-password"
              method="post">

            <div class="form-group">
                <label>Current Password</label>
                <input type="password"
                       name="currentPassword"
                       required>
            </div>

            <div class="form-group">
                <label>New Password</label>
                <input type="password"
                       name="newPassword"
                       minlength="8"
                       required>
            </div>

            <div class="form-group">
                <label>Confirm New Password</label>
                <input type="password"
                       name="confirmPassword"
                       minlength="8"
                       required>
            </div>

            <button type="submit" class="btn">
                Change Password
            </button>

        </form>

    </div>

</div>

</body>
</html>
