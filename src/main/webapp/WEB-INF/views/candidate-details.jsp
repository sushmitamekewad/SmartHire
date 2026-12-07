<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Candidate Details | SmartHire</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 30px;
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            color: #263445;
        }

        .container {
            max-width: 950px;
            margin: 20px auto;
        }

        .card {
            background: white;
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.07);
            margin-bottom: 20px;
        }

        h1 {
            color: #183153;
            margin-top: 0;
        }

        h2 {
            color: #183153;
            font-size: 19px;
            border-bottom: 1px solid #e5eaf0;
            padding-bottom: 10px;
            margin-top: 25px;
        }

        .info {
            margin: 15px 0;
            line-height: 1.7;
        }

        .score {
            font-size: 32px;
            font-weight: bold;
            color: #16834a;
        }

        .progress {
            width: 100%;
            height: 13px;
            background: #e9edf3;
            border-radius: 20px;
            overflow: hidden;
            margin: 12px 0;
        }

        .progress-fill {
            height: 100%;
            background: #16834a;
            border-radius: 20px;
        }

        .status {
            display: inline-block;
            padding: 7px 14px;
            border-radius: 20px;
            background: #e8efff;
            color: #244d91;
            font-weight: bold;
        }

        .evaluation {
            display: inline-block;
            padding: 9px 16px;
            border-radius: 7px;
            background: #e8f5ed;
            color: #16834a;
            font-weight: bold;
            margin-top: 8px;
        }

        .skill-list {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 15px;
        }

        .skill {
            padding: 9px 14px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: bold;
        }

        .matched {
            background: #e5f6eb;
            color: #16834a;
        }

        .missing {
            background: #fff0ed;
            color: #c0392b;
        }

        .extracted {
            background: #eef4ff;
            color: #2457c5;
        }

        .empty {
            color: #7b8794;
            padding: 12px;
            background: #f8fafc;
            border-radius: 7px;
        }

        .resume-text {
            background: #f8fafc;
            padding: 18px;
            border-radius: 8px;
            white-space: pre-wrap;
            overflow-wrap: anywhere;
            line-height: 1.6;
            max-height: 500px;
            overflow-y: auto;
            border: 1px solid #e5eaf0;
        }

        .btn {
            display: inline-block;
            padding: 11px 18px;
            margin: 8px 8px 8px 0;
            border-radius: 6px;
            text-decoration: none;
            color: white;
            background: #2457c5;
        }

        .btn-download {
            background: #16834a;
        }

        .btn:hover {
            opacity: 0.85;
        }

        @media(max-width: 600px) {
            body {
                padding: 12px;
            }

            .card {
                padding: 18px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <!-- CANDIDATE PROFILE -->
    <div class="card">

        <h1>Candidate Profile</h1>

        <div class="info">
            <strong>Candidate Name:</strong>
            <c:out value="${candidate.candidateName}"/>
        </div>

        <div class="info">
            <strong>Email:</strong>
            <c:out value="${candidate.email}"/>
        </div>

        <div class="info">
            <strong>Resume File:</strong>
            <c:out value="${candidate.resumeFileName}"/>
        </div>

        <div class="info">
            <strong>Application Status:</strong>
            <span class="status">
                <c:out value="${candidate.status}"/>
            </span>
        </div>

    </div>

    <!-- AI SCREENING REPORT -->
    <div class="card">

        <h1>AI Resume Screening Report</h1>

        <h2>Resume Match Score</h2>

        <div class="score">
            <c:out value="${candidate.matchScore}"/>%
        </div>

        <div class="progress">
            <div class="progress-fill"
                 style="width: ${candidate.matchScore > 100 ? 100 : (candidate.matchScore < 0 ? 0 : candidate.matchScore)}%;">
            </div>
        </div>

        <h2>Screening Evaluation</h2>

        <div class="evaluation">
            <c:out value="${screeningResult}"/>
        </div>

        <h2>Matched Skills</h2>

        <div class="skill-list">

            <c:choose>
                <c:when test="${not empty matchedSkills}">

                    <c:forEach var="skill" items="${matchedSkills}">
                        <span class="skill matched">
                            ✓ <c:out value="${skill}"/>
                        </span>
                    </c:forEach>

                </c:when>

                <c:otherwise>
                    <div class="empty">
                        No required skills matched.
                    </div>
                </c:otherwise>
            </c:choose>

        </div>

        <h2>Missing Required Skills</h2>

        <div class="skill-list">

            <c:choose>
                <c:when test="${not empty missingSkills}">

                    <c:forEach var="skill" items="${missingSkills}">
                        <span class="skill missing">
                            ✕ <c:out value="${skill}"/>
                        </span>
                    </c:forEach>

                </c:when>

                <c:otherwise>
                    <div class="empty">
                        All required skills were found!
                    </div>
                </c:otherwise>
            </c:choose>

        </div>

        <h2>All Extracted Technical Skills</h2>

        <div class="skill-list">

            <c:choose>
                <c:when test="${not empty candidate.skills}">

                    <c:forEach var="skill"
                               items="${candidate.skills.split(',')}">

                        <span class="skill extracted">
                            <c:out value="${skill.trim()}"/>
                        </span>

                    </c:forEach>

                </c:when>

                <c:otherwise>
                    <div class="empty">
                        No technical skills detected.
                    </div>
                </c:otherwise>
            </c:choose>

        </div>

    </div>

    <!-- ORIGINAL RESUME -->
    <div class="card">

        <h2>Original Resume</h2>

        <c:choose>
            <c:when test="${not empty candidate.resumeData}">

                <a class="btn btn-download"
                   href="${pageContext.request.contextPath}/candidates/download/${candidate.id}">
                    Download Original PDF
                </a>

            </c:when>

            <c:otherwise>

                <p>
                    Original PDF is unavailable. This candidate may have
                    been uploaded before PDF storage was added.
                </p>

            </c:otherwise>
        </c:choose>

    </div>

    <!-- EXTRACTED RESUME TEXT -->
    <div class="card">

        <h2>Extracted Resume Text</h2>

        <div class="resume-text">
            <c:out value="${candidate.extractedText}"/>
        </div>

    </div>

    <a class="btn"
       href="${pageContext.request.contextPath}/candidates/job/${candidate.job.id}">
        Back to Candidates
    </a>

</div>

</body>
</html>
