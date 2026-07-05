package com.example.expensetracker.web;

import com.example.expensetracker.dao.ExpenseDao;
import com.example.expensetracker.dao.IncomeDao;
import com.example.expensetracker.model.Expense;
import com.example.expensetracker.model.Income;
import com.example.expensetracker.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/expense/*")
public class ExpenseServlet extends HttpServlet {

    private ExpenseDao expenseDao;
    private IncomeDao incomeDao;

    @Override
    public void init() {
        expenseDao = new ExpenseDao();
        incomeDao = new IncomeDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login");
            return;
        }

        String action = request.getPathInfo();
        if (action == null) action = "/list";

        switch (action) {
            case "/list":
                listExpenses(request, response);
                break;
            case "/new":
                request.getRequestDispatcher("/expense-form.jsp")
                        .forward(request, response);
                break;
            case "/edit":
                showEditForm(request, response);
                break;
            case "/delete":
                deleteExpense(request, response);
                break;
            default:
                listExpenses(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login");
            return;
        }

        String action = request.getPathInfo();
        if (action == null) action = "/list";

        switch (action) {
            case "/insert":
                insertExpense(request, response);
                break;
            case "/update":
                updateExpense(request, response);
                break;
            default:
                listExpenses(request, response);
        }
    }

    private void listExpenses(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User loggedUser = (User) session.getAttribute("loggedUser");

        // Expenses
        List<Expense> expenses = expenseDao.getExpensesByUser(loggedUser.getId());
        double totalAmount = 0;
        Map<String, Double> categoryTotals = new LinkedHashMap<>();
        for (Expense e : expenses) {
            totalAmount += e.getAmount();
            categoryTotals.merge(e.getCategory(), e.getAmount(), Double::sum);
        }

        // Incomes
        List<Income> incomes = incomeDao.getIncomesByUser(loggedUser.getId());
        double totalIncome = 0;
        for (Income i : incomes) {
            totalIncome += i.getAmount();
        }

        // Combined Transactions list
        List<Map<String, Object>> transactions = new ArrayList<>();

        // Income transactions add karo
        for (Income i : incomes) {
            Map<String, Object> t = new HashMap<>();
            t.put("date", i.getDate());
            t.put("title", i.getTitle());
            t.put("category", i.getCategory());
            t.put("amount", i.getAmount());
            t.put("type", "income");
            transactions.add(t);
        }

        // Expense transactions add karo
        for (Expense e : expenses) {
            Map<String, Object> t = new HashMap<>();
            t.put("date", e.getDate());
            t.put("title", e.getTitle());
            t.put("category", e.getCategory());
            t.put("amount", e.getAmount());
            t.put("type", "expense");
            transactions.add(t);
        }

        // Date ke hisaab se sort karo (latest pehle)
        transactions.sort((a, b) -> {
            LocalDate d1 = (LocalDate) a.get("date");
            LocalDate d2 = (LocalDate) b.get("date");
            return d2.compareTo(d1);
        });

        request.setAttribute("expenses", expenses);
        request.setAttribute("incomes", incomes);
        request.setAttribute("transactions", transactions);
        request.setAttribute("totalAmount", totalAmount);
        request.setAttribute("totalIncome", totalIncome);
        request.setAttribute("categoryTotals", categoryTotals);

        request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Expense expense = expenseDao.getExpense(id);
        request.setAttribute("expense", expense);
        request.getRequestDispatcher("/expense-form.jsp").forward(request, response);
    }

    private void insertExpense(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        User loggedUser = (User) session.getAttribute("loggedUser");

        String title = request.getParameter("title");
        double amount = Double.parseDouble(request.getParameter("amount"));
        String category = request.getParameter("category");
        LocalDate date = LocalDate.parse(request.getParameter("date"));

        Expense expense = new Expense(title, amount, category, date, loggedUser);
        expenseDao.saveExpense(expense);
        response.sendRedirect(request.getContextPath() + "/expense/list");
    }

    private void updateExpense(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        User loggedUser = (User) session.getAttribute("loggedUser");

        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        double amount = Double.parseDouble(request.getParameter("amount"));
        String category = request.getParameter("category");
        LocalDate date = LocalDate.parse(request.getParameter("date"));

        Expense expense = new Expense(title, amount, category, date, loggedUser);
        expense.setId(id);
        expenseDao.updateExpense(expense);
        response.sendRedirect(request.getContextPath() + "/expense/list");
    }

    private void deleteExpense(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        expenseDao.deleteExpense(id);
        response.sendRedirect(request.getContextPath() + "/expense/list");
    }
}