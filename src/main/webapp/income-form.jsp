<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Income</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f0f2f5;
            min-height: 100vh;
        }
        .navbar {
            background: white;
            padding: 18px 35px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
        }
        .navbar h1 { font-size: 22px; color: #1a1a2e; font-weight: 700; }
        .back-btn {
            background: #f0f2f5;
            color: #333;
            border: 1px solid #ddd;
            padding: 9px 18px;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
        }
        .main {
            display: flex;
            justify-content: center;
            padding: 40px 20px;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            width: 500px;
        }
        .container h2 {
            color: #1a1a2e;
            margin-bottom: 30px;
            font-size: 24px;
            font-weight: 700;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            color: #555;
            margin-bottom: 6px;
            font-weight: 600;
            font-size: 14px;
        }
        input, select {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 15px;
            transition: border-color 0.3s;
            background: #fafafa;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #22c55e;
            background: white;
        }
        button {
            width: 100%;
            padding: 14px;
            background: #22c55e;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 10px;
            transition: background 0.3s;
        }
        button:hover { background: #16a34a; }
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h1>💰 Expense Tracker</h1>
    <a href="${pageContext.request.contextPath}/expense/list" class="back-btn">
        ← Back to Dashboard
    </a>
</div>

<div class="main">
    <div class="container">
        <h2>➕ Add Income</h2>

        <form action="${pageContext.request.contextPath}/income/insert" method="post">
            <div class="form-group">
                <label>Title</label>
                <input type="text" name="title"
                       placeholder="e.g. Monthly Salary"
                       required/>
            </div>

            <div class="form-group">
                <label>Amount (Rs.)</label>
                <input type="number" name="amount"
                       placeholder="e.g. 50000"
                       step="0.01" required/>
            </div>

            <div class="form-group">
                <label>Category</label>
                <select name="category" required>
                    <option value="">-- Select Category --</option>
                    <option value="Salary">Salary</option>
                    <option value="Freelance">Freelance</option>
                    <option value="Business">Business</option>
                    <option value="Investment">Investment</option>
                    <option value="Gift">Gift</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="form-group">
                <label>Date</label>
                <input type="date" name="date" required/>
            </div>

            <button type="submit">Add Income</button>
        </form>
    </div>
</div>

</body>
</html>