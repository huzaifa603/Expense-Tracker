# 💰 Expense Tracker

A full-stack **Expense Tracker** web application built with **Java Servlets, JSP, and Hibernate (JPA)**, backed by a **PostgreSQL** database. Users can register, log in, and manage their personal expenses with a clean, modern dashboard showing income/expense summaries and category-wise breakdowns.

## 🖼️ Screenshots

**Login Page** — Sign in / Sign up with email & password
<img width="1349" height="596" alt="image" src="https://github.com/user-attachments/assets/05e867c0-4284-45ad-a3f0-4d95b1f0bad6" />
<img width="590" height="558" alt="image" src="https://github.com/user-attachments/assets/f40955cb-beef-49a4-bb7b-f77a30de3d6a" />


**Dashboard** — Monthly income & expenses, card overview, income vs. expense chart, and category-wise expense breakdown
<img width="1362" height="598" alt="image" src="https://github.com/user-attachments/assets/ee40353f-773b-40a2-90ee-6432ab9b06e0" />
<img width="1366" height="607" alt="image" src="https://github.com/user-attachments/assets/a6110128-221a-4a1f-9497-be77ee37aa72" />
<img width="1340" height="377" alt="image" src="https://github.com/user-attachments/assets/80771e90-60d8-4c33-b7a8-658a594d2db0" />
<img width="750" height="555" alt="image" src="https://github.com/user-attachments/assets/08fb1219-3c7d-447a-80ad-c1aafb3830d5" />
<img width="787" height="579" alt="image" src="https://github.com/user-attachments/assets/80c28e5f-d0d3-4dbe-bd38-4656da11c46d" />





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
