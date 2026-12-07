<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Job - SmartHire</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            margin: 0;
            padding: 35px;
        }

        .container {
            max-width: 650px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.08);
        }

        h2 {
            color: #263b80;
            text-align: center;
        }

        label {
            display: block;
            margin-top: 17px;
            font-weight: bold;
            color: #333;
        }

        input, textarea, select {
            width: 100%;
            padding: 11px;
            margin-top: 7px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 14px;
        }

        textarea {
            resize: vertical;
            min-height: 100px;
        }

        button {
            width: 100%;
            margin-top: 25px;
            padding: 12px;
            background: #3448a5;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
        }

        .back {
            display: block;
            margin-top: 18px;
            text-align: center;
            color: #3448a5;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Edit Job Opening</h2>

    <form method="post"
          action="${pageContext.request.contextPath}/jobs/update/${job.id}">

        <label>Job Title</label>
        <input type="text"
               name="title"
               value="<c:out value='${job.title}'/>"
               required>

        <label>Job Description</label>
        <textarea name="description" required><c:out value="${job.description}"/></textarea>

        <label>Required Skills</label>
        <textarea name="requiredSkills" required><c:out value="${job.requiredSkills}"/></textarea>

        <label>Location</label>
        <input type="text"
               name="location"
               value="<c:out value='${job.location}'/>"
               required>

        <label>Employment Type</label>
        <select name="employmentType" required>
            <option value="Full-Time" ${job.employmentType == 'Full-Time' ? 'selected' : ''}>Full-Time</option>
            <option value="Part-Time" ${job.employmentType == 'Part-Time' ? 'selected' : ''}>Part-Time</option>
            <option value="Internship" ${job.employmentType == 'Internship' ? 'selected' : ''}>Internship</option>
            <option value="Contract" ${job.employmentType == 'Contract' ? 'selected' : ''}>Contract</option>
        </select>

        <button type="submit">Update Job</button>

    </form>

    <a class="back"
       href="${pageContext.request.contextPath}/jobs">
        ← Back to My Jobs
    </a>

</div>

</body>
</html>
