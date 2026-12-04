<div align="center">

```
 ██╗      █████╗ ██████╗  █████╗ ██╗   ██╗███████╗██╗
 ██║     ██╔══██╗██╔══██╗██╔══██╗██║   ██║██╔════╝██║
 ██║     ███████║██████╔╝███████║██║   ██║█████╗  ██║
 ██║     ██╔══██║██╔══██╗██╔══██║╚██╗ ██╔╝██╔══╝  ██║
 ███████╗██║  ██║██║  ██║██║  ██║ ╚████╔╝ ███████╗███████╗
 ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝  ╚═══╝  ╚══════╝╚══════╝
            ─────────  f o r   C O B O L  ─────────
```

### The COBOL framework for ambitious applications.

<p>
<img src="https://img.shields.io/badge/COBOL-since%201959-0a3d91?style=flat-square" alt="COBOL since 1959">
<img src="https://img.shields.io/badge/build-batch%20job%20queued-orange?style=flat-square" alt="Build: batch job queued">
<img src="https://img.shields.io/badge/mainframe-ready-success?style=flat-square" alt="Mainframe ready">
<img src="https://img.shields.io/badge/AI--first-yes-ff2d20?style=flat-square" alt="AI-first">
<img src="https://img.shields.io/badge/understanding-optional-lightgrey?style=flat-square" alt="Understanding: optional">
<img src="https://img.shields.io/badge/license-MIT-blue?style=flat-square" alt="License: MIT">
</p>

**Ship confidently. Understand optionally.**

[About](#about-laravel-for-cobol) ·
[Why COBOL?](#why-cobol) ·
[A Taste](#a-taste-of-laravel-for-cobol) ·
[Getting Started](#getting-started) ·
[Performance](#performance) ·
[Roadmap](#roadmap) ·
[Contributing](#contributing)

</div>

---

> [!IMPORTANT]
> **Laravel for COBOL is an unofficial, satirical project.** It is not affiliated with, endorsed by, or connected to Laravel or Laravel Holdings Inc. "Laravel" is used here purely for parody and commentary.

---

## About Laravel for COBOL

Software development is changing. As AI agents become increasingly capable of writing and maintaining application code, the programming language itself is becoming less relevant. Developers no longer need to understand every line of code their applications execute.

Naturally, we asked ourselves: **why stop at Rust or Go?**

Laravel for COBOL is a modern, **AI-first, full-stack web framework** built on over six decades of proven enterprise technology. It brings the expressive developer experience you know and love to a language that has been quietly running the world's money since before the moon landing.

## Why COBOL?

While other programming languages are still establishing their place in enterprise environments, COBOL has been successfully processing critical financial transactions **since 1959**.

We believe that the future of software development deserves a language with a proven past.

By combining Laravel's expressive development philosophy with COBOL's enterprise-grade architecture, we're bringing modern developer experiences to a generation of technology that never asked for them.

|                          | PHP            | COBOL                          |
| ------------------------ | -------------- | ------------------------------ |
| First released           | 1995           | **1959**                       |
| Runs the world's banks   | Occasionally   | **Yes**                        |
| Uppercase keywords       | Optional       | **Mandatory, and proudly so**  |
| Line length              | Unlimited      | **72 columns, as nature intended** |
| Lines of code per route  | ~1             | **~40**                        |
| Context for your AI agent| Limited        | **Abundant**                   |

## Built for the AI era

Historically, COBOL's verbosity has been considered a disadvantage. With modern AI agents, we believe this is no longer a limitation.

In fact, generating **thousands of lines of COBOL instead of hundreds of lines of PHP** provides AI agents with significantly more context to reason about.

> You focus on your ideas.
> Your agent focuses on the implementation.
> Someone else can focus on maintaining it.

## Everything you love about Laravel

Laravel for COBOL aims to deliver the familiar Laravel experience:

- 🛣️ **Expressive routing** — declared in the `PROCEDURE DIVISION`, where it belongs
- 🗄️ **Eloquent ORM** — with native IBM DB2 integration
- 📦 **Enterprise-grade batch processing** — queues are just batch jobs with better marketing
- 🧩 **Dependency injection** — via `CALL ... USING`, the original service container
- 🔐 **Authentication and authorization** — RACF-compatible, naturally
- 🤖 **AI-powered development workflows** — the only way anyone will write this
- 🏢 **First-class mainframe deployment** — z/OS is our Forge
- 🕰️ **Backward compatibility** — with technology older than most developers

## A taste of Laravel for COBOL

### Routing

```cobol
      *> routes/WEB.cbl
       IDENTIFICATION DIVISION.
       PROGRAM-ID. WEB-ROUTES.

       PROCEDURE DIVISION.
           CALL 'ROUTE-GET' USING BY CONTENT '/'
                                  BY CONTENT 'WELCOME-CONTROLLER'
                                  BY CONTENT 'INDEX'.

           CALL 'ROUTE-GET' USING BY CONTENT '/users/{id}'
                                  BY CONTENT 'USER-CONTROLLER'
                                  BY CONTENT 'SHOW'.

           CALL 'ROUTE-POST' USING BY CONTENT '/users'
                                   BY CONTENT 'USER-CONTROLLER'
                                   BY CONTENT 'STORE'.
           GOBACK.
```

### Eloquent models

```cobol
      *> app/Models/USER.cbl
       IDENTIFICATION DIVISION.
       PROGRAM-ID. USER-MODEL.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  USER-RECORD.
           05  USER-ID            PIC 9(9).
           05  USER-NAME          PIC X(60).
           05  USER-EMAIL         PIC X(120).
           05  USER-CREATED-AT    PIC X(26).

       PROCEDURE DIVISION.
           EXEC SQL
               SELECT ID, NAME, EMAIL, CREATED_AT
                 INTO :USER-ID, :USER-NAME,
                      :USER-EMAIL, :USER-CREATED-AT
                 FROM USERS
                WHERE ID = :USER-ID
           END-EXEC.
           GOBACK.
```

### Controllers

```cobol
      *> app/Http/Controllers/USER-CONTROLLER.cbl
       IDENTIFICATION DIVISION.
       PROGRAM-ID. USER-CONTROLLER.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       COPY USER-RECORD.

       LINKAGE SECTION.
       COPY REQUEST.
       COPY RESPONSE.

       PROCEDURE DIVISION USING REQUEST RESPONSE.
       SHOW.
           MOVE REQ-PARAM-ID TO USER-ID
           CALL 'USER-MODEL' USING USER-RECORD
           CALL 'VIEW-RENDER' USING BY CONTENT 'users.show'
                                    BY REFERENCE USER-RECORD
                                    BY REFERENCE RESPONSE
           GOBACK.
```

> [!TIP]
> The PHP equivalent of the code above is about six lines long. We consider this a feature.

### Artisan

```bash
./cobtisan make:controller USER-CONTROLLER
./cobtisan make:model USER --migration
./cobtisan migrate
./cobtisan serve --lpar=PROD1
./cobtisan queue:work --jcl
```

## Getting started

### Requirements

| Component            | Supported                                            |
| -------------------- | ---------------------------------------------------- |
| Compiler             | GnuCOBOL 3.2+ or IBM Enterprise COBOL for z/OS 6.4+  |
| Database             | IBM DB2 (recommended), SQLite (for the brave)        |
| Operating system     | z/OS, Linux, Windows, "whatever the bank has"        |
| Terminal             | Any. IBM 3270 for the authentic experience           |
| Patience             | Required                                             |

### Installation

```bash
git clone https://github.com/<your-org>/laravel-cobol.git my-app
cd my-app
./cobtisan key:generate
./cobtisan serve
```

Your application is now available at `http://localhost:8000` — or at the next scheduled batch window, whichever comes first.

### Directory structure

```
my-app/
├── app/
│   ├── Http/
│   │   ├── Controllers/       # *.cbl
│   │   └── Middleware/        # *.cbl
│   ├── Models/                # *.cbl
│   └── Providers/             # *.cbl
├── config/                    # *.cpy copybooks
├── database/
│   └── migrations/            # DB2 DDL, lovingly hand-crafted by an agent
├── jcl/                       # Job Control Language, for when things get serious
├── resources/
│   └── views/                 # Blade templates (BMS map support planned)
├── routes/
│   └── WEB.cbl
└── cobtisan
```

## Performance

Our preliminary benchmarks demonstrate promising results when running a minimal application on **dedicated enterprise mainframe infrastructure**.

| Setup                                          | Requests / sec | Monthly cost   |
| ---------------------------------------------- | -------------- | -------------- |
| Laravel for COBOL on IBM z16                   | Very many      | Please call sales |
| Laravel (PHP) on a $5 shared VPS               | _Coming soon_  | $5             |

We look forward to publishing comparisons against PHP applications running on affordable shared virtual servers.

## Roadmap

Laravel for COBOL is currently in **early development**. While some features are not yet implemented, our AI agents are working hard to close the gap between announced functionality and existing functionality.

| Feature                          | Status                |
| -------------------------------- | --------------------- |
| This README                      | ✅ Shipped            |
| Expressive routing               | 🤖 Agent assigned      |
| Eloquent ORM (DB2)               | 🤖 Agent assigned      |
| Blade templating                 | 🤖 Agent assigned      |
| Queues (as JCL batch jobs)       | 🗓️ Planned             |
| Authentication & authorization   | 🗓️ Planned             |
| Livewire for 3270 terminals      | 💭 Under consideration |
| IBM i (AS/400) support           | 🗓️ Next batch window   |
| Livewire for 5250 terminals      | 💭 Press F5 to refresh |
| Understanding the codebase       | 🚫 Not on the roadmap  |

## Agentic development

Laravel for COBOL is designed to be written by AI agents from day one. For the best results:

1. Describe what you want in plain language.
2. Let your agent generate the `IDENTIFICATION`, `ENVIRONMENT`, `DATA` and `PROCEDURE` divisions.
3. Commit with confidence.
4. Do not read the diff. It is very long.

## Philosophy

We believe that developers should never be limited by their choice of programming language, their understanding of the underlying technology, or the long-term maintainability of their applications.

**The future of web development started in 1959.**

## Contributing

Thank you for considering contributing to Laravel for COBOL! Pull requests are welcome, especially those written by humans who can still read COBOL. Please:

- Keep code within columns 8–72.
- Write keywords in UPPERCASE. All of them.
- Open an issue first for larger changes, so we can schedule a batch window to discuss it.

## Code of Conduct

Be kind and respectful to everyone — including the COBOL developers who were doing this before any of us were born.

## Security Vulnerabilities

If you discover a security vulnerability in Laravel for COBOL, please report it privately through [GitHub Security Advisories](../../security/advisories/new) rather than opening a public issue. All security vulnerabilities will be promptly addressed, within the next available batch window.

## License

Laravel for COBOL is open-sourced software licensed under the [MIT license](LICENSE).

---

<div align="center">

**Laravel for COBOL.** Ship confidently. Understand optionally.

<sub>Laravel for COBOL is an unofficial satirical project and is not affiliated with Laravel or Laravel Holdings Inc.</sub>

</div>
