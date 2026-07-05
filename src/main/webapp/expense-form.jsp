<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${expense != null ? 'Edit' : 'Add'} Expense</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f0f2f5;
            min-height: 100vh;
        }
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
        }
        .navbar h1 { font-size: 24px; }
        .back-btn {
            background: rgba(255,255,255,0.2);
            color: white;
            border: 1px solid white;
            padding: 8px 16px;
            border-radius: 20px;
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
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            width: 500px;
        }
        h2 {
            color: #333;
            margin-bottom: 30px;
            font-size: 24px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            color: #555;
            margin-bottom: 5px;
            font-weight: 600;
        }
        input, select {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 15px;
            transition: border-color 0.3s;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #667eea;
        }
        button {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 10px;
        }
        button:hover { opacity: 0.9; }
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
        <h2>${expense != null ? 'Edit Expense' : 'Add New Expense'}</h2>

        <form action="${pageContext.request.contextPath}/expense/${expense != null ? 'update' : 'insert'}"
              method="post">

            <!-- Edit ke liye ID hidden field -->
            <c:if test="${expense != null}">
                <input type="hidden" name="id" value="${expense.id}"/>
            </c:if>

            <div class="form-group">
                <label>Title</label>
                <input type="text" name="title"
                       placeholder="e.g. Grocery Shopping"
                       value="${expense != null ? expense.title : ''}"
                       required/>
            </div>

            <div class="form-group">
                <label>Amount (Rs.)</label>
                <input type="number" name="amount"
                       placeholder="e.g. 1500"
                       value="${expense != null ? expense.amount : ''}"
                       step="0.01" required/>
            </div>

            <div class="form-group">
                <label>Category</label>
                <select name="category" required>
                    <option value="">-- Select Category --</option>
                    <option value="Food" ${expense != null && expense.category == 'Food' ? 'selected' : ''}>Food</option>
                    <option value="Transport" ${expense != null && expense.category == 'Transport' ? 'selected' : ''}>Transport</option>
                    <option value="Shopping" ${expense != null && expense.category == 'Shopping' ? 'selected' : ''}>Shopping</option>
                    <option value="Bills" ${expense != null && expense.category == 'Bills' ? 'selected' : ''}>Bills</option>
                    <option value="Health" ${expense != null && expense.category == 'Health' ? 'selected' : ''}>Health</option>
                    <option value="Education" ${expense != null && expense.category == 'Education' ? 'selected' : ''}>Education</option>
                    <option value="Entertainment" ${expense != null && expense.category == 'Entertainment' ? 'selected' : ''}>Entertainment</option>
                    <option value="Other" ${expense != null && expense.category == 'Other' ? 'selected' : ''}>Other</option>
                </select>
            </div>

            <div class="form-group">
                <label>Date</label>
                <input type="date" name="date"
                       value="${expense != null ? expense.date : ''}"
                       required/>
            </div>

            <button type="submit">
                ${expense != null ? 'Update Expense' : 'Add Expense'}
            </button>
        </form>
    </div>
</div>

</body>
</html>