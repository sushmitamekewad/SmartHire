<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Candidates | SmartHire</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 35px;
            font-family: Arial, sans-serif;
            background: #f3f5fa;
            color: #24344d;
        }

        .container {
            max-width: 1400px;
            margin: auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 25px;
        }

        h1 {
            color: #244b91;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #68778a;
        }

        .back {
            background: #3459a5;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 7px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            min-width: 850px;
        }

        th, td {
            padding: 15px 12px;
            border-bottom: 1px solid #e5e7eb;
            text-align: left;
        }

        th {
            background: #3459a5;
            color: white;
        }

        tr:hover {
            background: #f7f9fc;
        }

        .action {
            color: #3459a5;
            text-decoration: none;
            font-weight: bold;
        }

        .status {
            padding: 6px 10px;
            border-radius: 15px;
            font-size: 12px;
            background: #edf0f5;
        }

        .empty {
            text-align: center;
            padding: 35px;
            color: #777;
        }

        .count {
            color: #3459a5;
            font-weight: bold;
            margin-top: 15px;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="header">

        <div>
            <h1>All Candidates</h1>
            <p class="subtitle">
                Manage candidates across all your job openings.
            </p>
        </div>

        <a class="back"
           href="${pageContext.request.contextPath}/dashboard">
            Back to Dashboard
        </a>

    </div>

    <div class="card">

        <h2>Candidate Applications</h2>

        <p class="count">
            Total Candidates: ${candidates.size()}
        </p>

        <c:choose>

            <c:when test="${empty candidates}">

                <div class="empty">
                    <h3>No Candidates Found</h3>
                    <p>
                        Upload resumes through Manage Jobs
                        to see candidates here.
                    </p>
                </div>

            </c:when>

            <c:otherwise>

                <table>

                    <thead>
                    <tr>
                        <th>Candidate Name</th>
                        <th>Email</th>
                        <th>Applied For</th>
                        <th>Skills</th>
                        <th>Match Score</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>

                    <tbody>

                    <c:forEach var="candidate" items="${candidates}">

                        <tr>

                            <td>
                                <c:out value="${candidate.candidateName}"/>
                            </td>

                            <td>
                                <c:out value="${candidate.email}"/>
                            </td>

                            <td>
                                <c:out value="${candidate.job.title}"/>
                            </td>

                            <td>
                                <c:out value="${candidate.skills}"/>
                            </td>

                            <td>
                                <c:out value="${candidate.matchScore}"/>%
                            </td>

                            <td>
                                <span class="status">
                                    <c:out value="${candidate.status}"/>
                                </span>
                            </td>

                            <td>
                                <a class="action"
                                   href="${pageContext.request.contextPath}/candidates/details/${candidate.id}">
                                    View Details
                                </a>

                                <br><br>

                                <a class="action"
                                   href="${pageContext.request.contextPath}/candidates/job/${candidate.job.id}">
                                    View Job Candidates
                                </a>

                            </td>

                        </tr>

                    </c:forEach>

                    </tbody>

                </table>

            </c:otherwise>

        </c:choose>

    </div>

</div>

</body>
</html>
