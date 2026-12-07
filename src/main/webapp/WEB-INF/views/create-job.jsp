<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Create Job - SmartHire</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            margin: 0;
            padding: 40px;
        }

        .container {
            max-width: 650px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        h2 {
            color: #263b80;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input, textarea, select {
            width: 100%;
            padding: 11px;
            margin-top: 7px;
            border: 1px solid #d5d9e2;
            border-radius: 6px;
            box-sizing: border-box;
        }

        textarea {
            min-height: 110px;
            resize: vertical;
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

        button:hover {
            background: #26377f;
        }

        .back {
            display: inline-block;
            margin-top: 18px;
            color: #3448a5;
            text-decoration: none;
        }
    </style>
</head>

<body>
<div class="container">

    <h2>Post a New Job</h2>

    <form action="${pageContext.request.contextPath}/jobs/create"
          method="post">

        <label>Job Title</label>
        <input type="text" name="title"
               placeholder="e.g. Java Developer" required>

        <label>Job Description</label>
        <textarea name="description"
                  placeholder="Describe the job responsibilities..."
                  required></textarea>

        <label>Required Skills</label>
        <input type="text" name="requiredSkills"
               placeholder="Java, SQL, Spring, HTML" required>

        <label>Job Location</label>
        <input type="text" name="location"
               placeholder="e.g. Pune, Maharashtra" required>

        <label>Employment Type</label>
        <select name="employmentType" required>
            <option value="">Select employment type</option>
            <option value="Full Time">Full Time</option>
            <option value="Part Time">Part Time</option>
            <option value="Internship">Internship</option>
            <option value="Remote">Remote</option>
        </select>

        <button type="submit">Create Job</button>
    </form>

    <a class="back"
       href="${pageContext.request.contextPath}/dashboard">
        ← Back to Dashboard
    </a>

</div>
</body>
</html>
