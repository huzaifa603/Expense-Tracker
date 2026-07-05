package com.example.expensetracker.web;

import com.example.expensetracker.dao.IncomeDao;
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

@WebServlet("/income/*")
public class IncomeServlet extends HttpServlet {

    private IncomeDao incomeDao;

    @Override
    public void init() {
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
        if (action == null) action = "/new";

        switch (action) {
            case "/new":
                request.getRequestDispatcher("/income-form.jsp")
                        .forward(request, response);
                break;
            case "/delete":
                deleteIncome(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/expense/list");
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
        if (action == null) action = "/insert";

        switch (action) {
            case "/insert":
                insertIncome(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/expense/list");
        }
    }

    private void insertIncome(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        User loggedUser = (User) session.getAttribute("loggedUser");

        String title = request.getParameter("title");
        double amount = Double.parseDouble(request.getParameter("amount"));
        String category = request.getParameter("category");
        LocalDate date = LocalDate.parse(request.getParameter("date"));

        Income income = new Income(title, amount, category, date, loggedUser);
        incomeDao.saveIncome(income);
        response.sendRedirect(request.getContextPath() + "/expense/list");
    }

    private void deleteIncome(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        incomeDao.deleteIncome(id);
        response.sendRedirect(request.getContextPath() + "/expense/list");
    }
}