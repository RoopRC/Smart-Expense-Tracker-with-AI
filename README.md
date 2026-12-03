# Smart Expense Tracker with AI

## 1. Introduction

**Smart Expense Tracker with AI** is a Java-based web application
designed to help users manage their personal finances in one place.
Users can record and organize their income and expenses, manage monthly
budgets, and review their spending through reports. The application also
includes an **AI Expense Assistant** that allows users to ask questions
about expense management and receive AI-generated guidance.

The main goal of this project is to make personal money management
easier, more organized, and more understandable.

## 2. Technology Stack

  ## Technology Stack

| Layer | Technologies |
|---|---|
| Programming Language | Java 22 |
| Frontend | JSP, HTML, CSS, JavaScript |
| Backend | Java Servlets |
| ORM | Hibernate 6.6.4 |
| Database | MySQL |
| Web Server | Apache Tomcat 10.1.36 |
| Build Tool | Apache Maven |
| JSON Processing | Jackson Databind |
| AI Integration | OpenAI Responses API (`gpt-4.1-mini`) |
| Password Hashing | jBCrypt |
| Email | Jakarta Mail |
| Database Connectivity | Hibernate with MySQL Connector |
| IDE / Tools | Eclipse IDE, MySQL Workbench, Git and GitHub |

## 3. APIs Used

### 3.1 External API

**OpenAI Responses API**
- Endpoint: `https://api.openai.com/v1/responses`
- HTTP Method: `POST`
- Model: `gpt-4.1-mini`
- Purpose: Generates AI-powered answers to users’ questions about expense management, budgeting, and saving.
- The Java backend sends requests to OpenAI and processes the JSON response.

### 3.2 Internal Application Endpoints (Servlets)

The application uses Java Servlets to handle HTTP requests. These are servlet endpoints; they are not all REST APIs in the strict REST architectural sense.

| Endpoint | HTTP Method | Purpose |
|---|---|---|
| `/login` | GET, POST | Displays the login page and processes login details. |
| `/register` | POST | Processes user registration. |
| `/dashboard` | GET | Loads the user dashboard. |
| `/transactions` | GET, POST | Displays and processes transaction operations. |
| `/add-transaction` | GET | Loads the add-transaction page. |
| `/budgets` | GET, POST | Displays and processes budget operations. |
| `/reports` | GET | Loads expense reports. |
| `/forgot-password` | POST | Finds the account and displays its saved security question. |
| `/verify-security-answer` | POST | Verifies the user's security-question answer. |
| `/reset-password` | POST | Validates the security answer and updates the password. |
| `/set-security` | POST | Saves or updates the user's security question and hashed answer. |
| `/ai-chat` | POST | Receives an AI chat message and returns the generated response. |

### 3.3 Password Recovery Flow

Password recovery uses a **security question and answer**, not an OTP.

1. The user enters their registered email address.
2. `/forgot-password` finds the account and displays the saved security question.
3. `/verify-security-answer` checks the submitted answer against the stored BCrypt hash.
4. After successful verification, the user can proceed to reset the password.
5. `/reset-password` verifies the security answer and updates the password with a new BCrypt hash.

### 3.4 Supporting APIs and Libraries

| API / Library | Purpose |
|---|---|
| Jakarta Servlet API | Handles HTTP requests and responses in the web application. |
| Java HttpClient | Sends HTTP requests to the external OpenAI API. |
| Jackson Databind | Parses JSON responses and creates JSON request/response data. |
| Hibernate ORM | Maps Java entities to MySQL tables and manages persistence. |
| MySQL Connector | Enables Java/Hibernate connectivity to MySQL. |
| jBCrypt | Hashes passwords and security answers and verifies them. |

### 3.5 API Integration Workflow Diagram

The diagram below shows how the AI Assistant communicates with the internal servlet endpoint and the external OpenAI Responses API. Other application operations are handled by their respective Java Servlets and persisted through Hibernate and MySQL.

![API Integration Workflow](screenshots/api-workflow.png)
## 4. Project Folder Structure

The following structure reflects the actual project folders and files in the Eclipse project.

```text
Personal-Expense-Tracker/
│
├── .github/
├── .settings/
├── screenshots/
│   ├── api-workflow.png
│   ├── Add-transactions.png
│   ├── AI Expense Assistant.png
│   ├── Budgets.png
│   ├── Dashboard.png
│   ├── ForgotPassword.png
│   ├── Login.png
│   ├── MonthlyTransactions.png
│   ├── Register.png
│   ├── Reports.png
│   ├── ResetPassword.png
│   ├── SetBudgets.png
│   ├── Settings.png
│   └── Transactions.png
│
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   ├── com/expensetracker/
│   │   │   │   └── Main.java
│   │   │   ├── dao/
│   │   │   │   ├── BudgetDAO.java
│   │   │   │   ├── BudgetDAOImpl.java
│   │   │   │   ├── CategoryDAO.java
│   │   │   │   ├── CategoryDAOImpl.java
│   │   │   │   ├── TransactionDAO.java
│   │   │   │   ├── TransactionDAOImpl.java
│   │   │   │   └── UserDAO.java
│   │   │   ├── entity/
│   │   │   │   ├── Budget.java
│   │   │   │   ├── Category.java
│   │   │   │   ├── Transaction.java
│   │   │   │   └── User.java
│   │   │   ├── service/
│   │   │   │   ├── AIService.java
│   │   │   │   └── ExpenseService.java
│   │   │   ├── servlet/
│   │   │   │   ├── AddTransactionServlet.java
│   │   │   │   ├── AIChatServlet.java
│   │   │   │   ├── BudgetServlet.java
│   │   │   │   ├── DashboardServlet.java
│   │   │   │   ├── ForgotPasswordServlet.java
│   │   │   │   ├── GoogleLoginServlet.java
│   │   │   │   ├── LoginServlet.java
│   │   │   │   ├── LogoutServlet.java
│   │   │   │   ├── RegisterServlet.java
│   │   │   │   ├── ReportServlet.java
│   │   │   │   ├── ResetPasswordServlet.java
│   │   │   │   ├── SetSecurityServlet.java
│   │   │   │   ├── TransactionServlet.java
│   │   │   │   └── VerifySecurityAnswerServlet.java
│   │   │   └── util/
│   │   │       ├── EmailUtil.java
│   │   │       ├── HibernateShutdownListener.java
│   │   │       ├── HibernateUtil.java
│   │   │       └── PasswordUtil.java
│   │   ├── resources/
│   │   │   └── hibernate.cfg.xml
│   │   └── webapp/
│   │       ├── css/
│   │       │   ├── dashboard.css
│   │       │   └── style.css
│   │       ├── js/
│   │       │   ├── script.js
│   │       │   ├── settings.js
│   │       │   └── theme.js
│   │       ├── WEB-INF/
│   │       │   ├── lib/
│   │       │   ├── login.jsp
│   │       │   └── web.xml
│   │       ├── add-transaction.jsp
│   │       ├── ai-assistant.jsp
│   │       ├── budgets.jsp
│   │       ├── dashboard.jsp
│   │       ├── edit-transaction.jsp
│   │       ├── forgot-password.jsp
│   │       ├── index.jsp
│   │       ├── register.jsp
│   │       ├── reports.jsp
│   │       ├── reset-password.jsp
│   │       ├── security-question.jsp
│   │       ├── set-security.jsp
│   │       ├── settings.jsp
│   │       └── transactions.jsp
│   └── test/
│       ├── java/
│       └── resources/
│
├── target/                 # Generated build/deployment output
├── .classpath
├── .project
├── pom.xml
└── README.md
```

> Note: `target/` contains generated build output. The `WEB-INF/lib/` folder contains the JAR libraries packaged with the web application. Eclipse also displays items such as Java Resources, Referenced Libraries, and Deployed Resources as project views; they are not additional source folders.

## 5. Project Features and Properties

### 5.1 User Authentication

-   User registration and login.
-   Session-based user authentication.
-   User-specific access to application pages and data.
-   Password hashing using jBCrypt.

### 5.2 Dashboard

-   Provides a central overview of personal financial activity.
-   Helps users navigate to the main modules of the application.
-   Displays financial information available to the logged-in user.

### 5.3 Transaction Management

-   Add and manage personal financial transactions.
-   Organize transactions using categories.
-   View transaction records.
-   Maintain transaction information in the MySQL database.

### 5.4 Category Management

-   Organize transactions into categories.
-   Make expense records easier to understand and review.

### 5.5 Budget Management

-   Create monthly budgets.
-   Associate budgets with categories.
-   Store budget month, year, and spending limit.
-   Review budget information to help control spending.

### 5.6 Reports

-   View expense information in a report-oriented section.
-   Use recorded transaction data to understand spending.

### 5.7 Settings

-   Access application settings from a dedicated page.

### 5.8 AI Expense Assistant

-   Provides a chat interface for asking expense-related questions.
-   Sends the user's message to a Java servlet through an HTTP POST
    request.
-   Uses the OpenAI Responses API through the `AIService` class.
-   Uses the `gpt-4.1-mini` model to generate responses.
-   Processes JSON request and response data using Jackson.
-   Maintains chat history in the user's HTTP session.
-   The AI response is guidance; it should not be treated as a
    substitute for verified financial records or professional financial
    advice.

### 5.9 Database and Persistence

-   Uses MySQL to store application data.
-   Uses Hibernate ORM to map Java entity classes to database tables.
-   Uses Maven to manage project dependencies and build the application.

## 6. Application Workflow

``` mermaid
flowchart TD
    A([Start]) --> B[Open Expense Tracker]
    B --> C{Already registered?}
    C -- No --> D[Register Account]
    D --> E[Login]
    C -- Yes --> E[Login]
    E --> F{Credentials valid?}
    F -- No --> E
    F -- Yes --> G[Create User Session]
    G --> H[Dashboard]

    H --> I[Manage Transactions]
    H --> J[Manage Categories]
    H --> K[Manage Budgets]
    H --> L[View Reports]
    H --> M[Open Settings]
    H --> N[AI Expense Assistant]

    I --> O[(MySQL Database)]
    J --> O
    K --> O
    L --> O

    N --> P[AIChatServlet]
    P --> Q[AIService]
    Q --> R[OpenAI Responses API]
    R --> S[AI Generated Reply]
    S --> N

    O --> H
    H --> T[Logout]
    T --> U([End])
```

### AI Assistant Request Flow

1.  The user opens the AI Expense Assistant page.
2.  The user enters a message in the chat interface.
3.  JavaScript sends the message as JSON to the `/ai-chat` servlet
    endpoint.
4.  `AIChatServlet` reads the logged-in user's session and the message.
5.  `AIChatServlet` calls `AIService.getAIResponse()`.
6.  `AIService` sends a request to the OpenAI Responses API using the
    configured API key.
7.  The service reads the AI response and returns it to the servlet.
8.  The servlet sends a JSON response to the browser.
9.  The chat interface displays the answer.

## 7. Interview Ready

These questions cover the technologies, architecture, database,
authentication, and AI integration used in this project. Answers are
written as short explanations you can expand during an interview.

### Q1. What is the Smart Expense Tracker with AI project?

**Answer:** It is a Java-based web application for managing personal
finances. It helps users organize transactions, manage budgets, review
expense reports, and ask an AI assistant expense-related questions.

### Q2. Which technologies did you use in this project?

**Answer:** I used Java 22, JSP, Servlets, Hibernate, MySQL, Apache
Tomcat, Maven, HTML, CSS, JavaScript, Jackson, and the OpenAI Responses
API.

### Q3. What is JSP?

**Answer:** JSP stands for JavaServer Pages. It is a server-side
technology used to create dynamic web pages. JSP pages can display data
sent by Java servlets or other server-side components.

### Q4. What is a Servlet?

**Answer:** A Servlet is a Java class that handles requests and
responses in a web application. In this project, servlets handle
operations such as login and AI chat requests.

### Q5. What is the difference between JSP and Servlet?

**Answer:** JSP is mainly used to create the presentation layer, while
Servlets are Java classes commonly used to process requests, execute
application logic, and control the response.

### Q6. What is Hibernate?

**Answer:** Hibernate is an Object-Relational Mapping (ORM) framework.
It maps Java classes and objects to relational database tables and helps
perform database operations without writing every SQL statement
manually.

### Q7. Why did you use Hibernate in this project?

**Answer:** I used Hibernate to map Java entity classes to MySQL tables
and simplify database persistence operations. It also helps reduce
repetitive JDBC code.

### Q8. What is Maven?

**Answer:** Maven is a Java build and dependency-management tool. It
uses the `pom.xml` file to define project dependencies, plugins, and
build configuration.

### Q9. What is the purpose of MySQL?

**Answer:** MySQL is the relational database used to persist application
data, such as user and financial records.

### Q10. What is session management?

**Answer:** Session management maintains information about a user's
interaction across multiple HTTP requests. In this project, the HTTP
session is used to identify the logged-in user and keep user-specific
chat history.

### Q11. How does login work in your project?

**Answer:** The user submits login details to the server. The
application validates the credentials and, when they are valid, stores
the user's identity in the HTTP session. Protected pages and operations
can then check the session.

### Q12. Why should passwords be hashed?

**Answer:** Passwords should not be stored as plain text. Hashing stores
a one-way representation of the password, making it harder for someone
who obtains the database to read users' original passwords. This project
uses jBCrypt for password hashing.

### Q13. What is the purpose of a DAO?

**Answer:** DAO stands for Data Access Object. It separates database
access code from other application logic. If a DAO layer is used, it
provides methods for operations such as saving, retrieving, updating,
and deleting records.

### Q14. What is the purpose of the AI Expense Assistant?

**Answer:** It allows users to ask expense-related questions through a
chat interface and receive AI-generated guidance using the OpenAI API.

### Q15. How does your application communicate with the AI model?

**Answer:** The browser sends the user's message as JSON to the
`AIChatServlet`. The servlet calls `AIService`, which sends an HTTP
request to the OpenAI Responses API and processes the returned response.

### Q16. Why did you use Jackson?

**Answer:** Jackson is a Java library for converting Java objects to
JSON and JSON to Java objects. It is used to read the incoming chat
request and prepare the JSON response.

### Q17. What is an API?

**Answer:** An API, or Application Programming Interface, defines how
software components communicate. In this project, the Java backend
communicates with the OpenAI Responses API to request AI-generated
responses.

### Q18. Why should an API key be stored securely?

**Answer:** An API key is a secret credential. It should be stored in an
environment variable or secure configuration and must not be committed
to a public GitHub repository.

### Q19. What is the role of Apache Tomcat?

**Answer:** Apache Tomcat is the servlet container and web server used
to deploy and run the JSP and Servlet web application.

### Q20. What is the role of `pom.xml`?

**Answer:** The `pom.xml` file contains Maven project configuration,
dependencies, plugins, and build settings.

### Q21. What is the difference between authentication and authorization?

**Answer:** Authentication verifies who the user is. Authorization
determines what an authenticated user is allowed to access or perform.

### Q22. What happens if the AI API request fails?

**Answer:** The backend should handle the failure, avoid exposing secret
keys or internal error details, and return a safe error response to the
frontend so the user knows the assistant could not respond.

### Q23. What improvements could be added in the future?

**Answer:** Possible improvements include stronger role and access
controls, more detailed analytics, downloadable reports, automated
budget alerts, improved AI context based on verified user data, and
automated tests.

### Q24. What was the most important learning from this project?

**Answer:** The project helped me understand how the frontend, Java
servlets, Hibernate ORM, MySQL database, and an external AI API work
together in a web application.

## 8. GitHub Repository

Add your actual GitHub repository URL after creating or publishing the
repository.

**Repository:**
`https://github.com/YOUR-USERNAME/Smart-Expense-Tracker-with-AI`

> Replace `YOUR-USERNAME` with your GitHub username.

## 9. YouTube Project Demo

Upload a screen-recorded demonstration of your application to YouTube
and paste the video link below.

**Project Demo Video:** `https://www.youtube.com/watch?v=YOUR-VIDEO-ID`

> Replace `YOUR-VIDEO-ID` with the ID from your own YouTube project
> demo. A walkthrough should ideally show registration/login, dashboard,
> transactions, budgets, reports, and the AI Expense Assistant.

## 10. Configuration Notes

-   Configure your MySQL database connection according to your project's
    Hibernate configuration.
-   Set the `OPENAI_API_KEY` environment variable before using the AI
    assistant.
-   Do not upload database passwords, API keys, or other secrets to
    GitHub.
-   Confirm that the Tomcat version and Java version configured in your
    IDE match the project requirements.

------------------------------------------------------------------------

**Project Name:** Smart Expense Tracker with AI\
**Built With:** Java, JSP, Servlets, Hibernate, MySQL, and OpenAI API
