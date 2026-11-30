# Smart Mentorship

English · [Português (Brasil)](README.pt-BR.md)

Fill out this README and keep it up to date. It is part of the deliverable and must remain at the root of the repository, together with DECISIONS.md and AI_LOG.md (and the Portuguese versions: README.pt-BR.md, DECISIONS.pt-BR.md, and AI_LOG.pt-BR.md).

Project documentation must be written in English (the main version is [README.md](README.md)), with a Portuguese version alongside it. Keep both versions aligned.

Create, inside the repository, the folders for each part of the project you develop (for example, /backend, /frontend, /docs). The organization is up to the team — describe it in the [Folder Structure](#folder-structure) section.

On day one, add the instructor as a collaborator on the repository with the email **adrianoanschau@gmail.com**.

## Team

- Cohort: TDS — mixed classes 6570, 6756, and 6863
- Tech Lead: Luísa Lopes
- Presentation Lead: Andrey Fernandes
- Members:
  - Luisa — luisalopes11
  - João Vitor — GHuser26-dev
  - Andrey — Andrey-Fernan10
  - Murilo — murilomachadofelix

## Theme / Domain

Smart mentorship — campus and community life

## Problem

Our application aims to address the difficulty students may face when trying to find and access academic mentorship tailored to their study needs.
This application targets primarily students who need academic support and want to find help from teaching assistants or mentors in specific subjects.

## Solution

Smart Mentorship is an application built to connect students with mentors and instructors, allowing students to find support according to their needs and subjects. The platform aims to make academic follow-up more organized and accessible, facilitating access to and management of mentorship information, supported by the Gemini API for question triage and smart filter generation (`POST /api/questions/ai-filters`), model fallback, multiple retries per model, and `localStorage` caching for filters.

MVPs – Smart Mentorship
1. User authentication:
  - User login.
  - Role identification (Instructor or Student).
  - Registration with name, email, and password.
2. Question management:
  - Students can submit questions.
  - Storage of question text.
  - Identification of the student who submitted the question.
3. AI smart filter:
  - Analysis of incoming questions.
  - Identification of related questions by correlation.
  - Routing/grouping of questions based on analysis results.
4. Instructor area:
  - Viewing the student question queue.
  - Accessing received questions.
  - Ability to answer questions.
5. Answer system:
  - Storage of answer text.
  - Linking the answer to the corresponding question.
  - Recording answer evaluation (`good_response`, initially false).
6. Answered questions view:
  - Displaying questions that already have answers.
  - Showing their corresponding answers to students.

## Stack

Languages and tools used:
  Front-End:
- JavaScript (HTML and CSS integrated under `src/main/resources/static`)

  Back-End:
- Java (Spring Boot, `HttpClient`, Spring JPA);
- Gemini API integration (`QuestionTriageService`) for triage and smart filters

The project will be developed initially for the web (served as a single service by the back-end, with static assets in `src/main/resources/static`).

## Folder Structure

Describe the repository organization. Adjust the example below to match the team's choice.

```text
/
├── README.md
├── README.pt-BR.md
├── DECISIONS.md
├── DECISIONS.pt-BR.md
├── AI_LOG.md
├── AI_LOG.pt-BR.md
├── .env.example
├── backend/
│   ├── pom.xml
│   ├── src/
│   │   └── main/
│   │       ├── java/
│   │       └── resources/
│   │           ├── application.properties
│   │           └── static/
└── docs/
```
## How to Run

### Prerequisites

Back-End:
  - Java JDK 17
  - Apache Maven
  - Spring Boot 3.3.5
  - PostgreSQL
  - Environment variables / .env with DATABASE_URL, DATABASE_USER, DATABASE_PASSWORD, and optionally GEMINI_API_KEY and GEMINI_MODEL

Front-End:
  - Up-to-date Web Browser

Development tools:
  - Visual Studio Code
  - Git

### Back-end

```bash
cd backend
mvn spring-boot:run
```

Run `backend/src/main/resources/schema.sql` once in the Supabase SQL Editor before starting the application. For local development, create a PostgreSQL database and copy `.env.example` to `.env`, then set the connection values.

### Deploy to Render with Supabase

1. In Supabase, open **SQL Editor**, run `backend/src/main/resources/schema.sql`, then select **Connect → Session pooler**. Use the pooler host on port `5432`, database `postgres`, and the username `postgres.<project-ref>`.
2. In Render, create a **Web Service** from this repository and select **Docker**. Keep the repository root as the build context so Render finds the root `Dockerfile`.
3. Configure `DATABASE_URL` as `jdbc:postgresql://<pooler-host>:5432/postgres?sslmode=require`, `DATABASE_USER` as `postgres.<project-ref>`, and `DATABASE_PASSWORD` as the Supabase database password. Add `GEMINI_API_KEY` if AI triage is needed.
4. The application validates the existing schema at startup (`ddl-auto=validate`); it does not create or update production tables.

Do not commit `.env` or database credentials. RLS is enabled with no client-facing policies; the application accesses PostgreSQL through its server-side database credentials.

## CI/CD

GitHub Actions pipeline configured to run build, lint, and tests on pull requests and pushes to the main branch (update according to active workflows in the repository).

## Links

- Repository:
- Deploy (if any):
- **https://github.com/Andrey-Fernan10/HACKATHON.git**