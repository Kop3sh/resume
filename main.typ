#import "@preview/resume-ofa:0.1.0": *

// ===========================================================================
// MASTER RESUME - Kirollos Nayrouz
// Change `role` below, recompile, and every section is filtered for that role.
//   "all"       everything (the full master, will run to 3+ pages)
//   "backend"   back-end / software developer (e.g. INTERPOL-style posts)
//   "devops"    DevOps / platform / SRE
//   "security"  security / DevSecOps
//   "ml"        ML engineering / MLOps
//   "research"  research / data / database engineer
//   "fullstack" full-stack / web / mobile
//   "ai"        AI-assisted development / LLM integration
// To tag a bullet for more roles, edit the first array of that bullet.
// Lines marked TODO need your confirmation before you send anything out.
// ===========================================================================
#let role = "all"

#let any-role = ("backend", "devops", "security", "ml", "research", "fullstack", "ai")
#let want(tags) = role == "all" or role in tags
#let bl(..items) = {
  let shown = items.pos().filter(i => want(i.at(0)))
  if shown.len() > 0 { list(..shown.map(i => i.at(1))) }
}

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

#let summaries = (
  all: [Software engineer (MSc Data and Intelligence for Smart Systems, BSc Electronics and Communications Engineering) with 2+ years of professional experience across back-end development, DevOps and security, ML model deployment and database research. Built and shipped REST APIs, containerised services on Kubernetes and realtime applications; published research on causal graph databases. English (IELTS 8), French (DELF B2), Arabic (native).],
  backend: [Software engineer with 2+ years of professional experience building REST APIs and back-end services, shipping containerised applications on Kubernetes (Docker, Helm, Argo CD, CI/CD pipelines) and securing them by design (CIS hardening, Vault-based encryption, vulnerability remediation). Experienced in code review, automated testing, technical documentation and production troubleshooting, in multicultural teams. English (IELTS 8), French (DELF B2), Arabic (native).],
  devops: [Software engineer with DevOps experience: Dockerised and Kubernetes deployments (Helm, Argo CD), CI/CD pipelines, VM hardening with CIS benchmarks and a cost-saving cloud migration (50% lower infrastructure cost). Comfortable on GCP, AWS and Linux. English (IELTS 8), French (DELF B2), Arabic (native).],
  security: [Software engineer with a security focus: CIS hardening across 6+ VMs (>95% remediation), 14+ vulnerability classes mitigated, OIDC/Auth0 integration, and Vault-based encryption strategies built for regulatory compliance. English (IELTS 8), French (DELF B2), Arabic (native).],
  ml: [Software engineer who deploys and serves ML models in production for health and education projects (Kubernetes, Argo CD), with a deep-learning graduation project and research on graph-based causal inference. MSc Data and Intelligence for Smart Systems. English (IELTS 8), French (DELF B2), Arabic (native).],
  research: [MSc researcher and software engineer: designed Causal4j, a database system that makes causal DAGs persistent and queryable, with a Neo4j extension and benchmarks (3.2x over Cypher patterns); paper for ICDE 2027. English (IELTS 8), French (DELF B2), Arabic (native).],
  fullstack: [Full-stack engineer (Python, Django, FastAPI, React, Svelte, Flutter) who has shipped production insurance, health and education platforms and realtime applications, from API and database design to deployment. English (IELTS 8), French (DELF B2), Arabic (native).],
  ai: [Software engineer using agentic AI-assisted development daily (OpenCode, Antigravity), with LLM API integration in side projects and ML model deployment experience in production. English (IELTS 8), French (DELF B2), Arabic (native).],
)

== Profile

#summaries.at(role)

== Experience

#if want(("backend", "fullstack", "ai")) [
#work(
  title: "Interview Engineer (Freelance / Contractor)",
  location: "Remote, Egypt",
  company: "Karat",
  dates: dates-helper(start-date: "Aug 2026", end-date: "Nov 2026"),
)
#bl(
  (any-role, [Facilitated technical interviews through Karat's platform, evaluating candidates' fundamental coding skills, algorithmic problem-solving and technical domain knowledge.]),
  (any-role, [Delivered detailed candidate feedback on coding style, communication, problem-solving approach and knowledge responses; collaborated with Karat to test internal products and processes.]),
)
]

#work(
  title: "Research Intern - Software Development",
  location: "Lyon, France",
  company: "LIRIS - Université Claude Bernard Lyon 1",
  dates: dates-helper(start-date: "Mar 2026", end-date: "Aug 2026"),
)
#bl(
  (("research", "backend", "ml", "ai"), [Designed and implemented Causal4j, a database management system that makes causal DAGs persistent, queryable first-class data objects instead of transient code artifacts, built on a property graph store.]),
  (("research", "ml"), [Researched and developed causal analysis frameworks in the Database Team, focusing on scalable graph-based causal inference algorithms.]),
  (("research", "backend"), [Unified relational statistical methods with native graph capabilities by engineering a Neo4j extension that uses a compiled bitset reachability index based on topological ordering.]),
  (("research", "backend", "devops"), [Wrote JUnit tests and benchmark suites: causal queries run in microseconds, 3.2x faster than standard Cypher patterns and orders of magnitude faster than external causal libraries.]),
  (("research", "ai", "ml"), [Documented design and results in shared technical docs, a LaTeX/Typst thesis and a scientific paper submitted to ICDE 2027; used AI coding assistants (Antigravity) to speed up development and testing.]),
  (any-role, [Tech: Java, Neo4j, Python, JUnit, Git/jj, LaTeX, Typst.]),
)

#work(
  title: "Software Engineer",
  location: "Alexandria, Egypt",
  company: "Applied Innovation Center - MCIT",
  dates: dates-helper(start-date: "Nov 2024", end-date: "Oct 2025"),
)
#bl(
  (("ml", "devops", "backend", "ai"), [Worked with the R&D team to deploy, serve and launch ML models and integrate them into health and education projects for Egypt's ICT ministry (main client), using Kubernetes, Docker, Helm charts and Argo CD.]),
  (("devops", "ml", "backend", "ai"), [Used GitLab CI to streamline deployments of the Loghat ML project.]),
  (("ml", "backend", "ai"), [Designed core components of an ML-powered English learning platform for Arabic/Egyptian speakers: data acquisition through a Telegram bot, REST API development and deployment.]),
  (("security", "backend", "ml"), [Integrated OIDC authentication into an in-house Label Studio fork, improving security and single sign-on across internal services.]),
  (("backend", "fullstack"), [Advocated PostgreSQL (JSONB, ltree) and replaced traditional ORMs with type-safe, compiled SQL via sqlc, significantly reducing query latency and improving the expressiveness of complex queries.]),
  (("fullstack", "ml"), [Developed an IIIF annotation tool for personalized cancer treatment with Baheya Foundation and Edge Hill University (British Council International Science Partnership Fund).]),
  (("backend", "fullstack"), [Reviewed code and provided technical oversight on deliverables from an external consulting firm; diagnosed and fixed a critical audio-recording distortion in the production Flutter mobile app.]),
  (any-role, [Tech: Python, FastAPI, React, PostgreSQL, Flutter/Dart, OIDC, Maven, Kubernetes, Docker, Helm, Argo CD, GitLab CI, Label Studio, Argilla, Git.]),
)

#work(
  title: "Full-Stack Software Engineer",
  location: "Smart-Village, Egypt",
  company: "Kaf Insurance",
  dates: dates-helper(start-date: "Nov 2023", end-date: "Nov 2024"),
)
#bl(
  (("devops", "backend"), [Migrated back-end services, set up VMs and Docker configurations and deployed 7 web and PostgreSQL instances to a local cloud provider, saving 50% of annual infrastructure costs.]),
  (("backend", "security", "devops"), [Maintained a legacy Flask insurance system; integrated PayMob and Auth0 to uphold FRA compliance regulations and decreased Docker build times by over 90%.]),
  (("security", "devops"), [Enforced CIS Hardening benchmarks on 6+ VMs (>95% remediation rate), mitigating 14+ vulnerability classes of varying severity across 3 codebases and platforms.]),
  (("security", "backend", "devops"), [Implemented secure static file serving with Nginx; planned data-encryption strategies using MinIO and SSE with HashiCorp Vault to meet legal and regulatory standards.]),
  (("backend", "fullstack", "devops"), [Introduced unit testing (Django tests) to validate product requirements and expected behaviour.]),
  (("fullstack", "backend"), [Integrated Meta and Firebase Analytics to track campaign conversion and expose purchase-flow bottlenecks; set up recurring billing through the Subsbase (Egyptian payment provider) GraphQL API, increasing revenue and decreasing the policy lapse rate.]),
  (any-role, [Tech: Python, Django, Flask, SQL, Flutter/Dart, Nginx, Docker, Git.]),
)

#work(
  title: "Freelance Python Developer (part-time)",
  location: "Remote, Egypt",
  company: "Upwork",
  dates: dates-helper(start-date: "Jan 2019", end-date: "Oct 2025"),
)
#bl(
  (("backend", "fullstack"), [Engineered a CLI Google Hangouts client from scratch in Python (hangups, asynchronous I/O) for bulk messaging, cutting broadcast effort by 50% compared with sending messages manually.]),
  (("devops", "security", "backend"), [Provisioned 7+ compute and PostgreSQL instances on GCP and managed their IAM roles and policies.]),
  (("backend", "fullstack"), [Cut Django data-import wait times by over 90% by moving file ingestion to Celery with a Redis broker, and fixed time-out issues.]),
)
// TODO: if you can export your Upwork contract history, use it to confirm the active periods/hours.

#if want(("backend", "security", "fullstack")) [
#work(
  title: "Part-time Nanodegree Session Lead (Contractor)",
  location: "Remote, Egypt",
  company: "Udacity (MCIT DECI program)",
  dates: dates-helper(start-date: "Sep 2023", end-date: "Oct 2025"),
)
#bl(
  (any-role, [Trained 90+ students in Python, data analysis, web development and cybersecurity principles; achieved a 4.5/5 average rating and an 83.45% graduation rate.]),
)
]

#if want(("fullstack",)) [
#work(
  title: "Open-source Developer",
  location: "Remote, Egypt",
  company: "GirlScript Summer of Code",
  dates: dates-helper(start-date: "May 2023", end-date: "Aug 2023"),
)
#bl(
  (any-role, [Adapted an existing Flutter desktop app (API Dash) to mobile platforms, created UI/UX mockups and modified the code accordingly.]),
)
]

#if want(("devops",)) [
#work(
  title: "Technical Support Engineer",
  location: "Alexandria, Egypt",
  company: "Bibliotheca Alexandrina",
  dates: dates-helper(start-date: "Mar 2023", end-date: "Oct 2023"),
)
#bl(
  (any-role, [Performed configurations, customizations and tuning of supported systems.]),
  (any-role, [Resolved tickets with systems and equipment, and maintained hardware for substandard performance or malfunctions.]),
  (any-role, [Led a 4-week training program for three summer interns and streamlined onboarding for new colleagues in the Remote Sites Unit.]),
)
]

== Projects

#if want(("fullstack", "ai", "backend")) [
#project(
  name: "Based - Resume forks",
)
#bl(
  (any-role, [Developed a realtime tool for versioned resume documents tailored to job postings (SpacetimeDB, Svelte, TypeScript), using an agentic AI-assisted workflow with OpenCode agents and skills to speed up delivery.]),
  (("ai", "backend", "fullstack"), [Integrated an LLM API (Antigravity API) that tailors a resume to a pasted job description by reviewing the existing resume versions.]),
)
]

#if want(("backend", "fullstack", "security", "devops")) [
#project(
  name: "Scout Inventory Management System - Scouts66",
  url: "https://scouts66.expo.app/"
)
#bl(
  (any-role, [Built a realtime platform to track inventory and loan transactions, improving loan transparency and auditability and replacing paper records.]),
  (any-role, [Used SpacetimeDB's type-safe SDK and relational engine to minimise moving parts; integrated Auth0 (OAuth, roles, third-party sign-in) and PostHog error tracking, session replay and analytics.]),
)
]

#if want(("backend", "devops")) [
#project(
  name: "HTTP Web Server in Go",
  url: "https://github.com/Kop3sh/http-server-go"
)
#bl(
  (any-role, [Built an HTTP server handling GET/POST requests, file serving, multiple concurrent connections and Gzip compression.]),
)
]

#if want(("backend", "fullstack", "security")) [
#project(
  name: "Twitter API Clone",
)
#bl(
  (any-role, [Developed 15+ CRUD endpoints using Test-Driven Development and experimented with authentication and role-based access control (RBAC) flows.]),
)
]


== Skills & Certifications

#skills(
  category: "Programming",
  items: "Python, Java, JavaScript/TypeScript, Go, C, Dart, SQL"
)
#skills(
  category: "Frameworks & Data",
  items: "Django, Flask, FastAPI, Celery, React, Svelte, Flutter, PostgreSQL, Redis, Neo4j, NoSQL, RabbitMQ, Apache Kafka, Apache Spark, TailwindCSS"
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
#bl(
  (("ml", "research"), [Graduation project: applied deep learning (Python, TensorFlow) to diagnose breast cancer from mammography and histopathology imaging.]),
)

#if want(()) [
#edu(
  institution: "Collège Saint-Marc",
  location: "Alexandria, Egypt",
  dates: dates-helper(start-date: "2015", end-date: "2017"),
  degree: "Thanaweya Amaa",
  consistent: true
)
]

== Extracurricular Activities

#extracurriculars(
  activity: "Scout Troop Leader, St. George Scouts & Guides Alexandria",
  dates: dates-helper(start-date: "Jun 2018", end-date: "Present")
)
#bl(
  (any-role, [Led a volunteer team, managed 5+ camps across Egypt and ran community service initiatives helping those in need.]),
)

#extracurriculars(
  activity: "Volunteer - Taizé Community, European Meeting (Paris)",
  dates: dates-helper(start-date: "Dec 2025", end-date: "Jan 2026")
)
#bl(
  (any-role, [Welcomed pilgrims from Europe and around the world, facilitated their stay with host families and organized hot beverages for 15k+ young participants.]),
)

#if want(("research", "ml")) [
#extracurriculars(
  activity: "Secretary / R&P Committee Head - IEEE SSCS Alex SC",
  dates: dates-helper(start-date: "Dec 2021", end-date: "Nov 2022"),
)
#bl(
  (any-role, [Published 10+ technical articles on Facebook and LinkedIn pages, increasing reach by 10%; trained 20+ members in writing skills and interviewed 5 candidates for the R&P committee.]),
)

#extracurriculars(
  activity: "Reports & Publications (R&P) Committee Volunteer - IEEE SSCS Alex SC",
  dates: dates-helper(start-date: "Jan 2021", end-date: "Dec 2021"),
)
#bl(
  (any-role, [Wrote multiple technical articles for the chapter's Facebook and LinkedIn pages.]),
  (any-role, [Documented chapter events such as Chipions.]),
)
]
