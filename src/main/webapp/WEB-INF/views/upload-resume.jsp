<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Upload Resume - SmartHire</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            padding: 40px;
        }

        .container {
            max-width: 550px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        h2 {
            color: #263b80;
        }

        label {
            display: block;
            margin-top: 18px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-top: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            padding: 13px;
            margin-top: 25px;
            background: #3448a5;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }

        .back {
            display: inline-block;
            margin-top: 20px;
            color: #3448a5;
            text-decoration: none;
        }

        .error {
            color: red;
            margin-top: 15px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Upload Candidate Resume</h2>

    <h3>${job.title}</h3>

    <form method="post"
          action="${pageContext.request.contextPath}/candidates/upload/${job.id}"
          enctype="multipart/form-data">

        <label>Candidate Name</label>
        <input type="text"
               name="candidateName"
               placeholder="Enter candidate name"
               required>

        <label>Candidate Email</label>
        <input type="email"
               name="email"
               placeholder="Enter candidate email"
               required>

        <label>Upload Resume (PDF only)</label>
        <input type="file"
               name="resume"
               accept=".pdf,application/pdf"
               required>

        <button type="submit">
            Upload & Screen Resume
        </button>

    </form>

    <p class="error">${error}</p>

    <a class="back"
       href="${pageContext.request.contextPath}/jobs">
        ← Back to Jobs
    </a>

</div>

</body>
</html>
