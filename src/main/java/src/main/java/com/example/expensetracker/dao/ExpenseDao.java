package com.example.expensetracker.dao;

import com.example.expensetracker.model.Expense;
import jakarta.persistence.*;
import java.util.List;

public class ExpenseDao {

    private static final EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("ExpensePU");

    // Naya expense save karna
    public void saveExpense(Expense expense) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction transaction = null;
        try {
            transaction = em.getTransaction();
            transaction.begin();
            em.persist(expense);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.isActive())
                transaction.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }

    // Expense update karna
    public void updateExpense(Expense expense) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction transaction = null;
        try {
            transaction = em.getTransaction();
            transaction.begin();
            em.merge(expense);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.isActive())
                transaction.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }

    // Expense delete karna
    public void deleteExpense(int id) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction transaction = null;
        try {
            transaction = em.getTransaction();
            transaction.begin();
            Expense expense = em.find(Expense.class, id);
            if (expense != null) {
                em.remove(expense);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.isActive())
                transaction.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }

    // ID se expense dhundhna
    public Expense getExpense(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Expense.class, id);
        } finally {
            em.close();
        }
    }

    // User ki saari expenses lena
    public List<Expense> getExpensesByUser(int userId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT e FROM Expense e WHERE e.user.id = :userId", Expense.class)
                    .setParameter("userId", userId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}