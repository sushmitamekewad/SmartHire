# SmartHire – Smart Automated Resume Screener & Recruiter Dashboard

## 1. Project Overview

SmartHire is a web-based recruitment management system designed to simplify the hiring process. It allows recruiters to manage job openings, upload candidate resumes, automatically extract resume information, calculate skill-matching scores, and rank candidates according to job requirements.

The system provides a centralized dashboard for recruiters to manage candidates and make faster, more informed hiring decisions.

## 2. Objectives

- Automate basic resume screening.
- Extract relevant skills from PDF resumes.
- Calculate candidate-job matching scores.
- Rank candidates based on their matching scores.
- Simplify candidate shortlisting and rejection.
- Provide a centralized recruiter dashboard.

## 3. Key Features

### Recruiter Management
- Recruiter registration and login.
- Profile management.
- Password change functionality.

### Job Management
- Create new job openings.
- View posted jobs.
- Edit job details.
- Delete job openings.
- Specify required skills and employment details.

### Resume Screening
- Upload candidate resumes in PDF format.
- Extract text from PDF resumes.
- Identify technical skills.
- Compare candidate skills with job requirements.
- Calculate matching percentages.
- Generate screening evaluations.

### Candidate Management
- View candidates for each job.
- Rank candidates by matching score.
- View detailed candidate information.
- View matched and missing skills.
- Download original PDF resumes.
- Shortlist, reject, or delete candidates.

### Dashboard
- Total jobs.
- Total candidates.
- Shortlisted candidates.
- Pending and rejected candidates.
- Average matching score.
- Candidate matching score distribution.

## 4. Technology Stack

| Component | Technology |
|---|---|
| Backend | Java |
| Web Framework | Spring MVC |
| Web Technologies | Servlets, JSP |
| ORM | Hibernate |
| Persistence | JPA |
| Database | MySQL |
| Frontend | JSP, HTML, CSS, JavaScript |
| PDF Processing | Apache PDFBox |
| Build Tool | Maven |
| Server | Apache Tomcat 10 |
| IDE | IntelliJ IDEA |
| Version Control | Git and GitHub |

## 5. System Workflow

1. Recruiter registers and logs into SmartHire.
2. Recruiter creates a job opening with required skills.
3. Recruiter uploads candidate PDF resumes.
4. The system extracts text from uploaded resumes.
5. Relevant skills are identified.
6. Extracted skills are compared with job requirements.
7. A matching score is calculated for each candidate.
8. Candidates are ranked according to their matching scores.
9. Recruiter reviews candidate details and shortlists or rejects candidates.

## 6. Resume Matching Approach

SmartHire currently uses rule-based skill extraction and matching.

- Resume text is extracted using Apache PDFBox.
- A predefined technical skill list is used to identify candidate skills.
- Extracted skills are compared with the required job skills.
- A matching percentage is calculated based on matched skills.
- Candidates are ranked according to their matching scores.

**Note:** The current implementation uses rule-based matching rather than a trained machine-learning model.

## 7. Project Structure

```text
SmartHire/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/smarthire/
│       │       ├── config/
│       │       ├── controller/
│       │       ├── entity/
│       │       ├── repository/
│       │       └── service/
│       │
│       ├── resources/
│       │
│       └── webapp/
│           ├── WEB-INF/
│           │   ├── views/
│           │   ├── dispatcher-servlet.xml
│           │   └── web.xml
│           ├── assets/
│           └── uploads/
│
├── pom.xml
└── README.md
```

## 8. Installation and Execution

### Prerequisites

- Java JDK 21
- Apache Maven
- MySQL Server
- Apache Tomcat 10.1
- IntelliJ IDEA (recommended)

### Step 1: Clone the Repository

```bash
git clone https://github.com/sushmitamekewad/SmartHire.git
```

### Step 2: Open the Project

Open the cloned SmartHire folder in IntelliJ IDEA and allow Maven to download dependencies.

### Step 3: Configure MySQL

Create the database:

```sql
CREATE DATABASE smarthire_db;
```

Configure your local MySQL username and password in `JpaConfig.java`.

### Step 4: Configure Tomcat

Configure Apache Tomcat 10.1 in IntelliJ IDEA and deploy the project using the `/SmartHire` context path.

### Step 5: Run the Application

Start the Tomcat server and open:

```text
http://localhost:8080/SmartHire/
```

Register a recruiter account and start using SmartHire.

## 9. Future Enhancements

- Machine-learning-based resume ranking.
- Advanced candidate filtering.
- Email notifications for shortlisted candidates.
- Recruiter analytics and reporting.
- Cloud-based resume storage.
- Role-based access control and improved password security.

## 10. Developer

**Project Name:** SmartHire – Smart Automated Resume Screener & Recruiter Dashboard

**GitHub:** https://github.com/sushmitamekewad/SmartHire

---

*Developed as an academic project to demonstrate Java web development, Spring MVC, JPA, Hibernate, MySQL, and automated resume screening.*