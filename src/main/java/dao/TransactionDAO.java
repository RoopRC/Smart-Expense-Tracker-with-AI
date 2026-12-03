package dao;

import java.util.List;
import entity.Transaction;

public interface TransactionDAO {

    void saveTransaction(Transaction transaction);

    Transaction getTransactionById(int id);

    List<Transaction> getAllTransactions();

    void updateTransaction(Transaction transaction);

    void deleteTransaction(int id);
}