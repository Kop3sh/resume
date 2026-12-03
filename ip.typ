#import "@preview/resume-ofa:0.1.0": *

#let name = "Kirollos Nayrouz"
#let location = "Lyon, France"
#let email = "kirollosnayrouz@outlook.com"
#let github = "github.com/Kop3sh"
#let linkedin = "linkedin.com/in/kirollos-n"
#let phone = "+33 651217442"

#show: resume.with(
  author: name,
  author-position: center,
  personal-info-position: center,
  location: location,
  email: email,
  github: github,
  linkedin: linkedin,
  phone: phone,
  accent-color: "#26428b",
  font: "New Computer Modern",
  font-size: 9.2pt,
  paper: "a4",
)

// ---------------------------------------------------------------------------
// TAILORED FROM MASTER RESUME FOR: INTERPOL Vacancy Notice 2137 - Software Developer (Grade 6)
// Lines marked TODO are for you to confirm. INTERPOL checks employment with official proof.
// ---------------------------------------------------------------------------

== Profile

Software engineer with 2+ years of professional experience building REST APIs and back-end services, shipping containerised applications on Kubernetes (Docker, Helm, Argo CD, CI/CD pipelines) and securing them by design (CIS hardening, Vault-based encryption, vulnerability remediation). Experienced in code review, automated testing, technical documentation, production troubleshooting and AI-assisted development, in multicultural teams. English (IELTS 8), French (DELF B2), Arabic (native).

== Experience

#work(
  title: "Interview Engineer (Contractor)",
  location: "Remote, Egypt",
  company: "Karat",
  dates: dates-helper(start-date: "Aug 2026", end-date: "Nov 2026"),
)
- Conducted structured technical interviews, assessing coding skills, algorithmic problem-solving and technical knowledge; delivered detailed written feedback on code quality, communication and problem-solving, and helped test Karat's internal products and processes.

#work(
  title: "Research Intern - Software Development",
  location: "Lyon, France",
  company: "LIRIS - Université Claude Bernard Lyon 1",
  dates: dates-helper(start-date: "Mar 2026", end-date: "Aug 2026"),
)
- Designed and implemented Causal4j, a database management system that makes causal DAGs persistent, queryable data objects; engineered a Neo4j extension using a compiled bitset reachability index based on topological ordering.
- Wrote JUnit tests and benchmark suites: causal queries run in microseconds, 3.2x faster than standard Cypher patterns and orders of magnitude faster than external causal libraries.
- Documented design and results in shared technical docs, a LaTeX/Typst thesis and a scientific paper for ICDE 2027; used AI coding assistants to speed up development and testing.
- Tech: Java, Neo4j, Python, JUnit, Git/jj, LaTeX.
// TODO: state the paper's status honestly (submitted / accepted / in preparation).

#work(
  title: "Software Engineer",
  location: "Alexandria, Egypt",
  company: "Applied Innovation Center - MCIT",
  dates: dates-helper(start-date: "Nov 2024", end-date: "Oct 2025"),
)
- Worked with the R&D team to deploy, serve and launch ML models and integrate them into health and education projects for Egypt's ICT ministry (main client), using Kubernetes, Docker, Helm charts and Argo CD.
- Designed core components of an ML-powered English learning platform for Arabic-speaking learners: data acquisition through a Telegram bot, REST API development and deployment.
- Integrated OIDC authentication into an in-house Label Studio fork, improving security and single sign-on across internal services.
- Advocated PostgreSQL (JSONB, ltree) and replaced traditional ORMs with type-safe, compiled SQL via sqlc, reducing query latency on complex queries.
- Developed an IIIF annotation tool for personalized cancer treatment with Baheya Foundation and Edge Hill University (British Council International Science Partnership Fund).
- Reviewed code and provided technical oversight on deliverables from an external consulting firm; diagnosed and fixed a critical audio-recording distortion in the production Flutter mobile app.
- Tech: Python, FastAPI, React, PostgreSQL, Flutter/Dart, OIDC, Maven, Kubernetes, Docker, Helm, Argo CD, Git.
// TODO: add a figure for the query-latency improvement if you have one.

#work(
  title: "Full-Stack Software Engineer",
  location: "Smart-Village, Egypt",
  company: "Kaf Insurance",
  dates: dates-helper(start-date: "Nov 2023", end-date: "Nov 2024"),
)
- Migrated back-end services and deployed 7 web and PostgreSQL instances with Docker on a local cloud provider, saving 50% of annual infrastructure costs.
- Maintained a legacy Flask insurance system; integrated PayMob and Auth0 to meet FRA compliance requirements and cut Docker build times by over 90%.
- Enforced CIS Hardening benchmarks on 6+ VMs (>95% remediation rate), mitigating 14+ vulnerability classes across 3 codebases and platforms.
- Implemented secure static file serving with Nginx and designed data-encryption strategies (MinIO, SSE with HashiCorp Vault) to meet legal and regulatory standards.
- Integrated Meta and Firebase Analytics to expose purchase-flow bottlenecks, and set up recurring billing through the Subsbase GraphQL API, increasing revenue and reducing policy lapses.
- Tech: Python, Django, Flask, SQL, Flutter/Dart, Nginx, Docker, Git.
// TODO: add where you used GitLab CI / GitHub Actions and Django unit tests, if here.

#work(
  title: "Freelance Python Developer (part-time)",
  location: "Remote, Egypt",
  company: "Upwork",
  dates: dates-helper(start-date: "Jan 2019", end-date: "Oct 2025"),
)
- Built a CLI Google Hangouts client in Python (hangups, asynchronous I/O) for bulk messaging, cutting broadcast effort by 50% compared with sending messages manually.
- Provisioned 7+ compute and PostgreSQL instances on GCP and managed their IAM roles and policies.
- Cut Django data-import wait times by over 90% by moving file ingestion to Celery with a Redis broker, and fixed time-out issues.
// TODO: add roughly how many months/hours you actively worked on Upwork (be accurate; part-time).

#work(
  title: "Part-time Nanodegree Session Lead (Contractor)",
  location: "Remote, Egypt",
  company: "Udacity (MCIT DECI program)",
  dates: dates-helper(start-date: "Sep 2023", end-date: "Oct 2025"),
)
- Trained 90+ students in Python, data analysis, web development and cybersecurity principles (4.5/5 average rating, 83.45% graduation rate).

#work(
  title: "Technical Support Engineer",
  location: "Alexandria, Egypt",
  company: "Bibliotheca Alexandrina",
  dates: dates-helper(start-date: "Mar 2023", end-date: "Oct 2023"),
)
- Configured, customized and tuned supported systems; resolved tickets and hardware/software malfunctions; led a 4-week training program for three interns and streamlined onboarding for new colleagues.

== Projects

#project(
  name: "Based - Resume forks",
)
- Developed a realtime tool for versioned resume documents tailored to job postings (SpacetimeDB, Svelte, TypeScript), using an agentic AI-assisted workflow with OpenCode agents and skills to speed up delivery.

#project(
  name: "Scout Inventory Management System - Scouts66",
  url: "https://scouts66.expo.app/"
)
- Built a realtime platform to track inventory and loan transactions, improving loan transparency and auditability and replacing paper records.
- Used SpacetimeDB's type-safe SDK to keep the architecture simple; integrated Auth0 (OAuth, roles, third-party sign-in) and PostHog error tracking, session replay and analytics.

#project(
  name: "Twitter API Clone",
)
- Developed 15+ CRUD endpoints using Test-Driven Development and experimented with authentication and role-based access control (RBAC) flows.
// TODO: name the side project(s) where you integrated an LLM API (Antigravity API) and add one bullet.

== Skills & Certifications

#skills(
  category: "Programming",
  items: "Python, Java, JavaScript/TypeScript, Go, C, Dart, SQL"
)
#skills(
  category: "Frameworks & Data",
  items: "Django, Flask, FastAPI, Celery, React, Svelte, Flutter, PostgreSQL, Redis, Neo4j, NoSQL, RabbitMQ, Apache Kafka, Apache Spark"
)
#skills(
  category: "DevOps & Security",
  items: "Git/jj, CI/CD (GitLab CI, GitHub Actions), Docker, Kubernetes, Helm, Argo CD, Nginx, HashiCorp Vault, GCP, AWS, Linux, Bash, Maven, Gradle, CIS Hardening, OIDC/Auth0"
)
#skills(
  category: "Engineering Practices",
  items: "Unit testing (Django tests, JUnit), TDD, benchmarking, code review, REST API design, technical documentation"
)
#skills(
  category: "AI-Assisted Development",
  items: "OpenCode (agentic workflows), Antigravity CLI; LLM API integration (Antigravity API) in personal projects"
)
#certificates(
  name: "AWS Certified Cloud Practitioner",
  url: "credly.com/earner/earned/badge/56b24e18-6d19-470f-8e37-59ebfd0f1850"
)

#language(
  language: "English",
  proficiency: "Proficient",
  date: "Jan 2025",
  cert: "IELTS Academic",
  score: "8",
  level: "C1"
)
#language(
  language: "French",
  date: "Oct 2016",
  proficiency: "Intermediate",
  cert: "DELF",
  level: "B2",
)
#language(
  language: "Arabic",
  proficiency: "Native",
)

== Education

#edu(
  institution: "Université Claude Bernard Lyon 1",
  location: "Lyon, France",
  dates: dates-helper(start-date: "2025", end-date: "2026"),
  degree: "MSc. M2 Data and Intelligence for Smart Systems (DISS)",
  consistent: true
)

#edu(
  institution: "Alexandria University",
  location: "Alexandria, Egypt",
  dates: dates-helper(start-date: "2017", end-date: "2022"),
  degree: "BSc. Electronics and Communications Engineering",
  consistent: true
)

== Relevant Activities

#extracurriculars(
  activity: "Troop Leader, Saint-Georges Scouts & Guides",
  dates: dates-helper(start-date: "Jan 2018", end-date: "Present")
)
- Led a volunteer team and organized 5+ youth camps across Egypt, plus community service initiatives.

#extracurriculars(
  activity: "Volunteer - Taizé Community, European Meeting (Paris)",
  dates: dates-helper(start-date: "Dec 2025", end-date: "Jan 2026")
)
- Welcomed international pilgrims, coordinated host-family stays and organized refreshments for 15k+ young participants in a multicultural setting.
