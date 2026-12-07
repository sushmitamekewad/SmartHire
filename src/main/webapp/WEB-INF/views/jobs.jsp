<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Jobs - SmartHire</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            margin: 0;
            padding: 35px;
        }

        .container {
            max-width: 1000px;
            margin: auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        h2, .job-card h3 {
            color: #263b80;
        }

        .add-btn, .edit-btn, .delete-btn {
            display: inline-block;
            color: white;
            padding: 10px 15px;
            text-decoration: none;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            margin-right: 6px;
        }

        .add-btn {
            background: #3448a5;
        }

        .edit-btn {
            background: #f0a020;
        }

        .delete-btn {
            background: #dc3545;
        }

        .job-card {
            background: white;
            padding: 22px;
            margin-bottom: 18px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.06);
        }

        .job-card h3 {
            margin-top: 0;
        }

        .skills {
            color: #3448a5;
            font-weight: bold;
        }

        .back {
            display: inline-block;
            margin-top: 20px;
            color: #3448a5;
            text-decoration: none;
        }

        .empty {
            background: white;
            padding: 30px;
            border-radius: 10px;
            text-align: center;
        }

        .actions {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 8px;
        }

        .actions form {
            margin: 0;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="header">
        <h2>My Job Openings</h2>

        <a class="add-btn"
           href="${pageContext.request.contextPath}/jobs/new">
            + Post New Job
        </a>
    </div>

    <c:choose>

        <c:when test="${empty jobs}">
            <div class="empty">
                <h3>No jobs posted yet</h3>
                <p>Create your first job opening to get started.</p>
            </div>
        </c:when>

        <c:otherwise>

            <c:forEach var="job" items="${jobs}">

                <div class="job-card">

                    <h3>
                        <c:out value="${job.title}"/>
                    </h3>

                    <p>
                        <strong>Location:</strong>
                        <c:out value="${job.location}"/>
                    </p>

                    <p>
                        <strong>Employment:</strong>
                        <c:out value="${job.employmentType}"/>
                    </p>

                    <p>
                        <strong>Description:</strong>
                        <c:out value="${job.description}"/>
                    </p>

                    <p class="skills">
                        Required Skills:
                        <c:out value="${job.requiredSkills}"/>
                    </p>

                    <div class="actions">

                        <a class="add-btn"
                           href="${pageContext.request.contextPath}/candidates/job/${job.id}">
                            View Candidates
                        </a>

                        <a class="edit-btn"
                           href="${pageContext.request.contextPath}/jobs/edit/${job.id}">
                            Edit Job
                        </a>

                        <form method="post"
                              action="${pageContext.request.contextPath}/jobs/delete/${job.id}"
                              onsubmit="return confirm('Are you sure you want to delete this job?');">

                            <button type="submit" class="delete-btn">
                                Delete Job
                            </button>

                        </form>

                    </div>

                </div>

            </c:forEach>

        </c:otherwise>

    </c:choose>

    <a class="back"
       href="${pageContext.request.contextPath}/dashboard">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>
