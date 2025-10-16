package com.example.demo3.repository;

import com.example.demo3.entity.Account;

import java.util.List;

public interface AccountRepository {
    Account save(Account account);
    Account update(int id, Account account);
    boolean delete(int id);
    Account findById(int id);
    Account findByUsername(String username);
    List<Account> findAll();
}
