# 💰 Expense Tracker

A full-stack **Expense Tracker** web application built with **Java Servlets, JSP, and Hibernate (JPA)**, backed by a **PostgreSQL** database. Users can register, log in, and manage their personal expenses with a clean, modern dashboard showing income/expense summaries and category-wise breakdowns.

## 🖼️ Screenshots

**Login Page** — Sign in / Sign up with email & password
**Dashboard** — Monthly income & expenses, card overview, income vs. expense chart, and category-wise expense breakdown

## ✨ Features

- 🔐 **User Authentication** — Register, Login, Logout (session-based)
- ➕ **Add Expenses** — Title, amount, category, and date
- ✏️ **Edit / Update** existing expenses
- 🗑️ **Delete** expenses
- 📊 **Dashboard Overview** — Total expenses, category-wise totals, and income vs. expense chart
- 📅 View filters (Daily / Weekly / Monthly / Yearly)
- 📁 Export option on the dashboard

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Language | Java 17 |
| Web Layer | Jakarta Servlets 6.1 + JSP + JSTL |
| ORM | Hibernate 6.4 (Jakarta Persistence / JPA) |
| Database | PostgreSQL |
| Build Tool | Maven |
| Server | Any Jakarta EE 6.0 compatible servlet container (e.g. Apache Tomcat 10+) |

## 📂 Project Structure

```
ExpenseTracker/
├── src/main/java/.../expensetracker/
│   ├── model/
│   │   ├── User.java          # User entity
│   │   └── Expense.java       # Expense entity
│   ├── dao/
│   │   ├── UserDao.java       # User DB operations
│   │   └── ExpenseDao.java    # Expense DB operations
│   └── web/
│       ├── AuthServlet.java    # Handles /auth/* (login, register, logout)
│       └── ExpenseServlet.java # Handles /expense/* (list, new, edit, delete)
├── src/main/resources/META-INF/
│   └── persistence.xml        # Hibernate/JPA + DB connection config
├── src/main/webapp/
│   ├── login.jsp
│   ├── register.jsp
│   ├── dashboard.jsp
│   ├── expense-form.jsp
│   └── WEB-INF/web.xml
└── pom.xml
```

## 🚀 Getting Started

### Prerequisites

- Java 17+
- Maven
- PostgreSQL installed and running
- A Jakarta EE 6.0 compatible servlet container (e.g. Apache Tomcat 10+)

### 1. Clone the repository

```bash
git clone https://github.com/your-username/your-repo-name.git
cd your-repo-name
```

### 2. Create the database

```sql
CREATE DATABASE expensetracker_db;
```

### 3. Configure database credentials

Update `src/main/resources/META-INF/persistence.xml` with your own PostgreSQL username and password:

```xml
<property name="jakarta.persistence.jdbc.url" value="jdbc:postgresql://localhost:5432/expensetracker_db"/>
<property name="jakarta.persistence.jdbc.user" value="your_db_username"/>
<property name="jakarta.persistence.jdbc.password" value="your_db_password"/>
```

> ⚠️ **Never commit real database credentials to GitHub.** Use placeholder values in the repo and keep your actual credentials local (or use environment variables / a `.gitignore`d config file).

Hibernate is configured with `hibernate.hbm2ddl.auto=update`, so tables (`users`, `expenses`) will be created automatically on first run.

### 4. Build the project

```bash
mvn clean package
```

This generates a `.war` file in the `target/` directory.

### 5. Deploy

Deploy the generated `.war` file to your servlet container (e.g. Tomcat's `webapps/` folder), then visit:

```
http://localhost:8080/ExpenseTracker/auth/login
```

## 🔌 Routes

| Route | Method | Description |
|---|---|---|
| `/auth/login` | GET/POST | Show login page / authenticate user |
| `/auth/register` | GET/POST | Show register page / create new user |
| `/auth/logout` | GET | Logout and invalidate session |
| `/expense/list` | GET | Show dashboard with all expenses |
| `/expense/new` | GET | Show add-expense form |
| `/expense/insert` | POST | Save a new expense |
| `/expense/edit` | GET | Show edit form for an expense |
| `/expense/update` | POST | Update an existing expense |
| `/expense/delete` | GET | Delete an expense |

## 📌 Notes

- Passwords are currently stored in plain text in the database — for production use, consider hashing passwords (e.g. with BCrypt) before storing.
- Session-based authentication is used; unauthenticated users are redirected to `/auth/login`.

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://github.com/your-username/your-repo-name/issues).

## 📄 License

This project is licensed under the MIT License.

## 👤 Author

**Syed Huzaifa Bilal**
