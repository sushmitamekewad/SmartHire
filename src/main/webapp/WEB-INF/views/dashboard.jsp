
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>SmartHire | Dashboard</title>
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

        .nav-links {
            display: flex;
            gap: 20px;
            align-items: center;
        }

        header a {
            color: white;
            text-decoration: none;
        }

        header a:hover {
            text-decoration: underline;
        }

        .container {
            padding: 35px;
        }

        .welcome {
            margin-bottom: 25px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .three-cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 3px 12px #0000000c;
        }

        .card h3 {
            color: #3156a3;
            margin-top: 0;
        }

        .card p {
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 0;
        }

        .actions {
            margin-top: 30px;
            background: white;
            padding: 25px;
            border-radius: 10px;
        }

        .btn {
            display: inline-block;
            background: #3156a3;
            color: white;
            text-decoration: none;
            padding: 12px 20px;
            border-radius: 6px;
            margin: 10px 10px 0 0;
        }

        .btn:hover {
            background: #243b64;
        }

        .chart-container {
            background: white;
            padding: 25px;
            border-radius: 10px;
            margin-top: 25px;
            box-shadow: 0 3px 12px #0000000c;
        }

        .chart-box {
            max-width: 650px;
            height: 350px;
            margin: 20px auto;
        }

        @media(max-width: 900px) {
            .cards {
                grid-template-columns: repeat(2, 1fr);
            }

            .three-cards {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 600px) {
            .container {
                padding: 20px;
            }

            header {
                padding: 18px 20px;
            }

            .nav-links {
                flex-wrap: wrap;
                gap: 12px;
            }
        }

        @media(max-width: 500px) {
            .cards,
            .three-cards {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<header>
    <h2>SmartHire</h2>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/dashboard">Home</a>
        <a href="${pageContext.request.contextPath}/jobs">Manage Jobs</a>
        <a href="${pageContext.request.contextPath}/candidates">View Candidates</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
        <a href="${pageContext.request.contextPath}/profile">My Profile</a>
    </div>
</header>

<div class="container">

    <!-- WELCOME SECTION -->
    <div class="welcome">
        <h1>Welcome, ${recruiter.fullName}!</h1>
        <p>${recruiter.companyName} | Recruiter Dashboard</p>
    </div>

    <!-- DYNAMIC DASHBOARD STATISTICS -->
    <div class="cards">

        <div class="card">
            <h3>Total Jobs</h3>
            <p>${totalJobs}</p>
        </div>

        <div class="card">
            <h3>Resumes Received</h3>
            <p>${totalCandidates}</p>
        </div>

        <div class="card">
            <h3>Shortlisted</h3>
            <p>${shortlistedCandidates}</p>
        </div>

        <div class="card">
            <h3>Average Match</h3>
            <p>${averageMatchScore}%</p>
        </div>

    </div>

    <!-- CANDIDATE STATUS BREAKDOWN -->
    <div class="actions">

        <h2>Candidate Status Breakdown</h2>

        <div class="three-cards">

            <div class="card">
                <h3>Pending</h3>
                <p>${pendingCandidates}</p>
            </div>

            <div class="card">
                <h3>Shortlisted</h3>
                <p>${shortlistedCandidates}</p>
            </div>

            <div class="card">
                <h3>Rejected</h3>
                <p>${rejectedCandidates}</p>
            </div>

        </div>
    </div>

    <!-- MATCH SCORE ANALYTICS -->
    <div class="actions">

        <h2>Match Score Analytics</h2>

        <div class="three-cards">

            <div class="card">
                <h3>Low Match (0–39%)</h3>
                <p>${lowMatchCandidates}</p>
            </div>

            <div class="card">
                <h3>Medium Match (40–69%)</h3>
                <p>${mediumMatchCandidates}</p>
            </div>

            <div class="card">
                <h3>High Match (70–100%)</h3>
                <p>${highMatchCandidates}</p>
            </div>

        </div>
    </div>

    <!-- DASHBOARD CHARTS -->
    <div class="actions">

        <h2>Candidate Analytics Charts</h2>

        <div class="chart-container">
            <h3>Candidate Status Distribution</h3>

            <div class="chart-box">
                <canvas id="statusChart"></canvas>
            </div>
        </div>

        <div class="chart-container">
            <h3>Resume Match Score Distribution</h3>

            <div class="chart-box">
                <canvas id="matchChart"></canvas>
            </div>
        </div>

    </div>

    <!-- RECRUITMENT MANAGEMENT -->
    <div class="actions">

        <h2>Recruitment Management</h2>

        <p>Manage job openings and screen candidate resumes.</p>

        <a class="btn"
           href="${pageContext.request.contextPath}/jobs">
            Manage Jobs
        </a>

        <a class="btn"
           href="${pageContext.request.contextPath}/candidates">
            View Candidates
        </a>

    </div>

</div>

<!-- CHART.JS -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
    const pending = Number("${pendingCandidates}");
    const shortlisted = Number("${shortlistedCandidates}");
    const rejected = Number("${rejectedCandidates}");

    const low = Number("${lowMatchCandidates}");
    const medium = Number("${mediumMatchCandidates}");
    const high = Number("${highMatchCandidates}");

    // Candidate Status Doughnut Chart
    new Chart(document.getElementById("statusChart"), {
        type: "doughnut",

        data: {
            labels: ["Pending", "Shortlisted", "Rejected"],

            datasets: [{
                data: [pending, shortlisted, rejected],

                backgroundColor: [
                    "#f1c40f",
                    "#2ecc71",
                    "#e74c3c"
                ],

                borderWidth: 2
            }]
        },

        options: {
            responsive: true,
            maintainAspectRatio: false
        }
    });

    // Match Score Bar Chart
    new Chart(document.getElementById("matchChart"), {
        type: "bar",

        data: {
            labels: ["Low Match", "Medium Match", "High Match"],

            datasets: [{
                label: "Number of Candidates",

                data: [low, medium, high],

                backgroundColor: [
                    "#e74c3c",
                    "#f1c40f",
                    "#2ecc71"
                ]
            }]
        },

        options: {
            responsive: true,
            maintainAspectRatio: false,

            scales: {
                y: {
                    beginAtZero: true,

                    ticks: {
                        precision: 0
                    }
                }
            }
        }
    });
</script>

</body>
</html>
