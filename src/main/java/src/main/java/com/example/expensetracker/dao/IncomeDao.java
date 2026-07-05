package com.example.expensetracker.dao;

import com.example.expensetracker.model.Income;
import jakarta.persistence.*;
import java.util.List;

public class IncomeDao {

    private static final EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("ExpensePU");

    public void saveIncome(Income income) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction transaction = null;
        try {
            transaction = em.getTransaction();
            transaction.begin();
            em.persist(income);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.isActive())
                transaction.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }

    public void deleteIncome(int id) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction transaction = null;
        try {
            transaction = em.getTransaction();
            transaction.begin();
            Income income = em.find(Income.class, id);
            if (income != null) {
                em.remove(income);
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

    public Income getIncome(int id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Income.class, id);
        } finally {
            em.close();
        }
    }

    public List<Income> getIncomesByUser(int userId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT i FROM Income i WHERE i.user.id = :userId", Income.class)
                    .setParameter("userId", userId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}