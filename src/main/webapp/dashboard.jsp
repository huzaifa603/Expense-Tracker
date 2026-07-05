<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Expense Tracker</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f0f4f8;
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
        .navbar .greeting h2 {
            font-size: 22px;
            color: #1a1a2e;
            font-weight: 700;
        }
        .navbar .right-nav {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .nav-btn {
            padding: 9px 18px;
            border-radius: 8px;
            border: 1px solid #ddd;
            background: white;
            font-size: 14px;
            cursor: pointer;
            color: #333;
        }
        .export-btn {
            padding: 9px 18px;
            border-radius: 8px;
            border: none;
            background: #f97316;
            color: white;
            font-size: 14px;
            cursor: pointer;
            font-weight: 600;
        }
        .logout-link {
            padding: 9px 18px;
            border-radius: 8px;
            border: 1px solid #ddd;
            background: white;
            font-size: 14px;
            color: #333;
            text-decoration: none;
        }
        .main { padding: 30px 35px; }
        .top-cards {
            display: grid;
            grid-template-columns: 1fr 1fr 1.2fr;
            gap: 20px;
            margin-bottom: 25px;
        }
        .card {
            background: white;
            border-radius: 16px;
            padding: 28px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
        }
        .card .card-title {
            font-size: 13px;
            color: #888;
            margin-bottom: 12px;
            font-weight: 600;
        }
        .card .card-amount {
            font-size: 32px;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 10px;
        }
        .card .card-change {
            font-size: 13px;
            color: #22c55e;
        }
        .my-card {
            background: linear-gradient(135deg, #22c55e, #16a34a);
            color: white;
            border-radius: 16px;
            padding: 28px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
        }
        .my-card .card-label {
            font-size: 13px;
            opacity: 0.8;
            margin-bottom: 20px;
        }
        .my-card .card-chip {
            width: 35px;
            height: 25px;
            background: #f59e0b;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .my-card .card-number {
            font-size: 18px;
            letter-spacing: 3px;
            margin-bottom: 12px;
            font-weight: 600;
        }
        .my-card .card-name {
            font-size: 14px;
            margin-bottom: 15px;
            opacity: 0.9;
        }
        .my-card .spending-label {
            font-size: 12px;
            opacity: 0.7;
            margin-bottom: 6px;
        }
        .my-card .spending-amount {
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 10px;
        }
        .progress-bar {
            background: rgba(255,255,255,0.3);
            border-radius: 10px;
            height: 6px;
        }
        .progress-fill {
            background: white;
            height: 6px;
            border-radius: 10px;
            width: 40%;
        }
        .bottom-section {
            display: grid;
            grid-template-columns: 1.8fr 1fr;
            gap: 20px;
            margin-bottom: 25px;
        }
        .overview-card {
            background: white;
            border-radius: 16px;
            padding: 28px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
        }
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .card-header h3 {
            font-size: 16px;
            font-weight: 700;
            color: #1a1a2e;
        }
        .expenses-panel {
            background: white;
            border-radius: 16px;
            padding: 28px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
        }
        .expenses-panel h3 {
            font-size: 16px;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 5px;
        }
        .expenses-panel .subtitle {
            font-size: 12px;
            color: #888;
            margin-bottom: 15px;
        }
        .total-amount {
            font-size: 28px;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 10px;
        }
        .tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 15px;
        }
        .tab {
            padding: 5px 14px;
            border-radius: 20px;
            font-size: 13px;
            cursor: pointer;
            border: none;
            background: #f0f4f8;
            color: #888;
        }
        .tab.active {
            background: #1a1a2e;
            color: white;
        }
        .category-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 8px 0;
            border-bottom: 1px solid #f0f0f0;
            font-size: 14px;
            color: #333;
        }
        .category-dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            display: inline-block;
            margin-right: 8px;
        }
        .transactions-card {
            background: white;
            border-radius: 16px;
            padding: 28px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
            margin-bottom: 30px;
        }
        .transactions-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .transactions-header h3 {
            font-size: 16px;
            font-weight: 700;
            color: #1a1a2e;
        }
        .header-btns {
            display: flex;
            gap: 10px;
        }
        .sort-btn {
            padding: 7px 16px;
            border-radius: 8px;
            border: 1px solid #ddd;
            background: white;
            font-size: 13px;
            cursor: pointer;
            color: #333;
        }
        .filter-btn {
            padding: 7px 16px;
            border-radius: 8px;
            border: 1px solid #ddd;
            background: white;
            font-size: 13px;
            cursor: pointer;
            color: #333;
        }
        table { width: 100%; border-collapse: collapse; }
        th {
            font-size: 12px;
            color: #888;
            text-align: left;
            padding: 10px 15px;
            background: #f8f9fa;
            text-transform: uppercase;
        }
        td {
            padding: 14px 15px;
            border-bottom: 1px solid #f5f5f5;
            font-size: 14px;
            color: #333;
        }
        tr:hover td { background: #fafafa; }
        .amount-income {
            color: #22c55e;
            font-weight: 700;
            background: #f0fdf4;
            padding: 4px 10px;
            border-radius: 6px;
        }
        .amount-expense {
            color: #ef4444;
            font-weight: 700;
            background: #fff1f2;
            padding: 4px 10px;
            border-radius: 6px;
        }
        .status-badge {
            background: #dcfce7;
            color: #16a34a;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .badge-food { background: #fef3c7; color: #d97706; }
        .badge-transport { background: #dbeafe; color: #2563eb; }
        .badge-shopping { background: #fce7f3; color: #db2777; }
        .badge-bills { background: #ede9fe; color: #7c3aed; }
        .badge-health { background: #dcfce7; color: #16a34a; }
        .badge-education { background: #e0f2fe; color: #0369a1; }
        .badge-entertainment { background: #fff1f2; color: #e11d48; }
        .badge-salary { background: #d1fae5; color: #065f46; }
        .badge-freelance { background: #ede9fe; color: #5b21b6; }
        .badge-business { background: #fef3c7; color: #92400e; }
        .badge-investment { background: #dbeafe; color: #1e40af; }
        .badge-gift { background: #fce7f3; color: #9d174d; }
        .badge-other { background: #f1f5f9; color: #475569; }
        .action-btns { display: flex; gap: 8px; }
        .edit-btn {
            background: #22c55e;
            color: white;
            border: none;
            padding: 6px 14px;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            font-size: 12px;
        }
        .delete-btn {
            background: #ef4444;
            color: white;
            border: none;
            padding: 6px 14px;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            font-size: 12px;
        }
        .no-data { text-align: center; padding: 40px; color: #888; }
        .fab {
            position: fixed;
            right: 30px;
            width: 55px;
            height: 55px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            transition: all 0.3s;
        }
        .fab-income {
            bottom: 100px;
            background: #22c55e;
            color: white;
        }
        .fab-income:hover { background: #16a34a; }
        .fab-expense {
            bottom: 30px;
            background: #ef4444;
            color: white;
        }
        .fab-expense:hover { background: #dc2626; }
        .fab-income::after {
            content: 'Add Income';
            position: absolute;
            right: 65px;
            background: #1a1a2e;
            color: white;
            padding: 5px 10px;
            border-radius: 6px;
            font-size: 12px;
            white-space: nowrap;
            opacity: 0;
            transition: opacity 0.3s;
        }
        .fab-expense::after {
            content: 'Add Expense';
            position: absolute;
            right: 65px;
            background: #1a1a2e;
            color: white;
            padding: 5px 10px;
            border-radius: 6px;
            font-size: 12px;
            white-space: nowrap;
            opacity: 0;
            transition: opacity 0.3s;
        }
        .fab-income:hover::after,
        .fab-expense:hover::after { opacity: 1; }
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <div class="greeting">
        <h2>Good Morning, ${sessionScope.loggedUser.name}!</h2>
    </div>
    <div class="right-nav">
        <button class="nav-btn">Daily ▾</button>
        <button class="nav-btn">📅 Today</button>
        <button class="export-btn">⬇ Export</button>
        <a href="${pageContext.request.contextPath}/auth/logout" class="logout-link">Logout</a>
    </div>
</div>

<!-- Main -->
<div class="main">

    <!-- Top Cards -->
    <div class="top-cards">
        <div class="card">
            <div class="card-title">Monthly Income</div>
            <div class="card-amount">
                Rs. <fmt:formatNumber value="${totalIncome}" pattern="#,##0.00"/>
            </div>
            <div class="card-change">↑ Track your income</div>
        </div>
        <div class="card">
            <div class="card-title">Monthly Expenses</div>
            <div class="card-amount">
                Rs. <fmt:formatNumber value="${totalAmount}" pattern="#,##0.00"/>
            </div>
            <div class="card-change">↑ This month</div>
        </div>
        <div class="my-card">
            <div class="card-label">My Card • Linked to primary wallet</div>
            <div class="card-chip"></div>
            <div class="card-number">**** **** **** ****</div>
            <div class="card-name">${sessionScope.loggedUser.name}</div>
            <div class="spending-label">Spending Limit</div>
            <div class="spending-amount">Rs. 50,000.00</div>
            <div class="progress-bar">
                <div class="progress-fill"></div>
            </div>
        </div>
    </div>

    <!-- Bottom Section -->
    <div class="bottom-section">
        <div class="overview-card">
            <div class="card-header">
                <h3>Overview</h3>
                <button class="nav-btn">Yearly ▾</button>
            </div>
            <canvas id="overviewChart" height="120"></canvas>
        </div>
        <div class="expenses-panel">
            <h3>All Expenses</h3>
            <div class="subtitle">Spending breakdown by category</div>
            <div class="total-amount">
                Rs. <fmt:formatNumber value="${totalAmount}" pattern="#,##0.00"/>
            </div>
            <div class="tabs">
                <button class="tab active">Daily</button>
                <button class="tab">Weekly</button>
                <button class="tab">Monthly</button>
            </div>
            <c:choose>
                <c:when test="${empty categoryTotals}">
                    <div style="color:#888;font-size:14px;text-align:center;padding:20px;">
                        No expenses yet!
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="cat" items="${categoryTotals}">
                        <div class="category-item">
                            <span>
                                <span class="category-dot" style="background:#4361ee;"></span>
                                ${cat.key}
                            </span>
                            <span>Rs. <fmt:formatNumber value="${cat.value}" pattern="#,##0"/></span>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Recent Transactions -->
    <div class="transactions-card">
        <div class="transactions-header">
            <h3>Recent Transactions</h3>
            <div class="header-btns">
                <button class="sort-btn">⇅ Sort</button>
                <button class="filter-btn">▼ Filter</button>
            </div>
        </div>
        <table>
            <thead>
            <tr>
                <th>Date</th>
                <th>Title</th>
                <th>Category</th>
                <th>Amount</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty transactions}">
                    <tr>
                        <td colspan="6" class="no-data">
                            No transactions yet! Use + to add income or − to add expense!
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="t" items="${transactions}">
                        <tr>
                            <td>${t.date}</td>
                            <td>${t.title}</td>
                            <td>
                                    <span class="badge badge-${t.category.toLowerCase()}">
                                            ${t.category}
                                    </span>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${t.type == 'income'}">
                                            <span class="amount-income">
                                                +<fmt:formatNumber value="${t.amount}" pattern="#,##0.00"/>
                                            </span>
                                    </c:when>
                                    <c:otherwise>
                                            <span class="amount-expense">
                                                -<fmt:formatNumber value="${t.amount}" pattern="#,##0.00"/>
                                            </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <span class="status-badge">Success</span>
                            </td>
                            <td>...</td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>

<!-- FAB Buttons -->
<a href="${pageContext.request.contextPath}/income/new"
   class="fab fab-income" title="Add Income">+</a>
<a href="${pageContext.request.contextPath}/expense/new"
   class="fab fab-expense" title="Add Expense">−</a>

<script>
    // Chart
    const ctx = document.getElementById('overviewChart').getContext('2d');
    const months = ['Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    const incomeData = [800, 900, 894, 700, 850, 600, 750, 800, 900, 850, 700];
    const expenseData = [400, 600, 768, 500, 700, 300, 600, 400, 800, 700, 500];

    new Chart(ctx, {
        type: 'bar',
        data: {
            labels: months,
            datasets: [
                {
                    label: 'Income',
                    data: incomeData,
                    backgroundColor: '#22c55e',
                    borderRadius: 6,
                },
                {
                    label: 'Expenses',
                    data: expenseData,
                    backgroundColor: '#f97316',
                    borderRadius: 6,
                }
            ]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { display: true, position: 'top' },
                tooltip: {
                    callbacks: {
                        label: function(context) {
                            return context.dataset.label + ': Rs. ' + context.raw;
                        }
                    }
                }
            },
            scales: {
                y: { beginAtZero: true, grid: { color: '#f0f0f0' } },
                x: { grid: { display: false } }
            }
        }
    });

    // Tabs
    const tabs = document.querySelectorAll('.tab');
    tabs.forEach(tab => {
        tab.addEventListener('click', () => {
            tabs.forEach(t => t.classList.remove('active'));
            tab.classList.add('active');
        });
    });
</script>

</body>
</html>