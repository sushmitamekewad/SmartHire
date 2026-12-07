<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Candidate Rankings - SmartHire</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            padding: 35px;
        }

        .container {
            max-width: 1400px;
            margin: auto;
        }

        h2 { color: #263b80; }

        .job-info {
            background: white;
            padding: 18px;
            border-radius: 10px;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 13px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        th {
            background: #3448a5;
            color: white;
        }

        .score {
            font-weight: bold;
            color: #16834a;
        }

        .status {
            background: #e9efff;
            padding: 6px 10px;
            border-radius: 5px;
        }

        .empty {
            background: white;
            padding: 30px;
            text-align: center;
            border-radius: 10px;
        }

        .btn {
            display: inline-block;
            padding: 10px 15px;
            background: #3448a5;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            margin: 15px 0;
        }

        .action-form {
            display: inline-block;
            margin: 3px;
        }

        .action-btn {
            display: inline-block;
            border: none;
            padding: 8px 10px;
            color: white;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-size: 13px;
        }

        .shortlist { background: #16834a; }
        .reject { background: #d97706; }
        .delete { background: #dc3545; }
        .details { background: #3448a5; }
        .download { background: #087e8b; }

        .back {
            display: block;
            margin-top: 20px;
            color: #3448a5;
            text-decoration: none;
        }

        .actions {
            min-width: 280px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Candidate Rankings</h2>

    <div class="job-info">
        <h3><c:out value="${job.title}"/></h3>

        <p>
            Required Skills:
            <c:out value="${job.requiredSkills}"/>
        </p>
    </div>

    <a class="btn"
       href="${pageContext.request.contextPath}/candidates/upload/${job.id}">
        + Upload New Resume
    </a>

    <c:choose>

        <c:when test="${empty candidates}">
            <div class="empty">
                <h3>No candidates found</h3>
                <p>Upload PDF resumes to start screening candidates.</p>
            </div>
        </c:when>

        <c:otherwise>

            <table>
                <tr>
                    <th>Candidate Name</th>
                    <th>Email</th>
                    <th>Extracted Skills</th>
                    <th>Match Score</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>

                <c:forEach var="candidate" items="${candidates}">
                    <tr>

                        <td>
                            <c:out value="${candidate.candidateName}"/>
                        </td>

                        <td>
                            <c:out value="${candidate.email}"/>
                        </td>

                        <td>
                            <c:out value="${candidate.skills}"/>
                        </td>

                        <td class="score">
                            <c:out value="${candidate.matchScore}"/>%
                        </td>

                        <td>
                            <span class="status">
                                <c:out value="${candidate.status}"/>
                            </span>
                        </td>

                        <td class="actions">

                            <!-- View Candidate Details -->
                            <a class="action-btn details"
                               href="${pageContext.request.contextPath}/candidates/details/${candidate.id}">
                                View Details
                            </a>

                            <!-- Download Original Resume -->
                            <c:if test="${not empty candidate.resumeData}">
                                <a class="action-btn download"
                                   href="${pageContext.request.contextPath}/candidates/download/${candidate.id}">
                                    Download PDF
                                </a>
                            </c:if>

                            <!-- Shortlist -->
                            <c:if test="${candidate.status ne 'Shortlisted'}">
                                <form class="action-form"
                                      method="post"
                                      action="${pageContext.request.contextPath}/candidates/status/${candidate.id}/shortlist">

                                    <button type="submit"
                                            class="action-btn shortlist">
                                        Shortlist
                                    </button>
                                </form>
                            </c:if>

                            <!-- Reject -->
                            <c:if test="${candidate.status ne 'Rejected'}">
                                <form class="action-form"
                                      method="post"
                                      action="${pageContext.request.contextPath}/candidates/status/${candidate.id}/reject">

                                    <button type="submit"
                                            class="action-btn reject">
                                        Reject
                                    </button>
                                </form>
                            </c:if>

                            <!-- Delete -->
                            <form class="action-form"
                                  method="post"
                                  action="${pageContext.request.contextPath}/candidates/delete/${candidate.id}"
                                  onsubmit="return confirm('Are you sure you want to delete this candidate?');">

                                <button type="submit"
                                        class="action-btn delete">
                                    Delete
                                </button>
                            </form>

                        </td>

                    </tr>
                </c:forEach>

            </table>

        </c:otherwise>

    </c:choose>

    <a class="back"
       href="${pageContext.request.contextPath}/jobs">
        &larr; Back to Jobs
    </a>

</div>

</body>
</html>
