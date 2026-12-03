
package com.expensetracker;

import service.ExpenseService;
import util.HibernateUtil;

public class Main {

    public static void main(String[] args) {

        System.out.println("PERSONAL EXPENSE TRACKER");

        try {

            ExpenseService service = new ExpenseService();

            System.out.println("\n------ FINANCIAL SUMMARY ------");

            System.out.println("Total Income: Rs. "
                    + service.getTotalIncome());

            System.out.println("Total Expenses: Rs. "
                    + service.getTotalExpenses());

            System.out.println("Available Balance: Rs. "
                    + service.getBalance());

            System.out.println("Monthly Expenses: Rs. "
                    + service.getMonthlyExpenses());

        } catch (Exception e) {

            e.printStackTrace();

        } finally {

            HibernateUtil.shutdown();
        }
    }
}