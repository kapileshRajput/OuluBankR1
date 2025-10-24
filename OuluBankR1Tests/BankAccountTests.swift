//
//  OuluBankR1Tests.swift
//  OuluBankR1Tests
//
//  Created by Mohammad Azam on 2/13/25.
//

import Testing
@testable import OuluBankR1

struct BankAccountTests {
    
    @Test(arguments: [DepositType.check, DepositType.cash])
    func deposit_amount_using_check_or_cash_increases_balance(_ depositType: DepositType) {
        // ARRANGE [Can be multiple arrange statements.]
        let bankAccount = BankAccount(accountNumber: "1223456", balance: 500)
        let depositAmount: Double = 200.0
        
        // ACT/ACTION [It is a good practice to make sure that ACT part is only a single line.]
        try? bankAccount.deposit(amount: depositAmount, depositType: depositType)
        
        // ASSERT [Can be multiple asserts.]
        #expect(bankAccount.getBalance() == 700)
    }
    
    @Test
    func depositing_using_transfer_will_charges_fee() {
        // Arrange
        let bankAccount = BankAccount(accountNumber: "123456", balance: 500)
        
        let depositAmount: Double = 200.0
        let expectedBalance: Double = 696.0
        
        // Act
        try? bankAccount.deposit(amount: depositAmount, depositType: .transfer)
        
        // Assert
        #expect(bankAccount.getBalance() == expectedBalance)
    }
    
    @Test
    func depositing_negetive_amount_results_in_invalid_amount_error() {
        let bankAccount = BankAccount(accountNumber: "123456", balance: 500)
        
        #expect(throws: BankAccountError.invalidAmount, "Depositing negative amount did not throw an error.") {
            try bankAccount.deposit(amount: -10, depositType: .check)
        }
    }
    
    @Test
    func withdrawing_amount_reduces_balance() {
        let bankAccount = BankAccount(accountNumber: "123456", balance: 500)
        
        try? bankAccount.withdraw(amount: 100, withdrawType: .check)
        
        #expect(bankAccount.getBalance() == 400)
    }
    
    @Test
    func withdrawing_with_insufficient_balace_results_in_penalty() {
        let bankAccount = BankAccount(accountNumber: "123456", balance: 500)
        
        try? bankAccount.withdraw(amount: 600, withdrawType: .check)
        
        #expect(bankAccount.getBalance() == 490)
    }
    
    @Test
    func withdrawing_negetive_amount_results_in_invalid_amount_error() {
        let bankAccount = BankAccount(accountNumber: "123456", balance: 500)
        
        #expect(
            throws: BankAccountError.invalidAmount,
            "Withdrawing negative amount did not throw an error.") {
                try bankAccount.withdraw(amount: -10, withdrawType: .check)
            }
    }
    
    
    @Test(arguments: [DepositType.cash, DepositType.check])
    func depositing_amount_using_check_or_cash_is_added_to_the_transaction_history(
        depositType: DepositType) {
        let bankAccount = BankAccount(accountNumber: "123456", balance: 500)
        
            try? bankAccount.deposit(amount: 100, depositType: depositType)
        
        let transactions = bankAccount.getTransactions()
        
        #expect(
            bankAccount.getTransactions().count == 1,
            "Transactions count was not increated after deposit."
        )
        #expect(transactions[0].amount == 100, "First transaction's amount is not matching.")
        #expect(transactions[0].type == .deposit, "First transaction's type is not matching.")
    }
    
    @Test
    func depositing_amount_using_transfer_adds_amount_after_transfer_fee_to_the_transaction_history() {
        let bankAccount = BankAccount(accountNumber: "123456", balance: 500)
        
        try? bankAccount.deposit(amount: 100, depositType: .transfer)
        
        let transactions = bankAccount.getTransactions()
        
        #expect(
            bankAccount.getTransactions().count == 1,
            "Transactions count was not increated after deposit."
        )
        #expect(transactions[0].amount == 98, "First transaction's amount is not matching.")
        #expect(transactions[0].type == .deposit, "First transaction's type is not matching.")
    }
    
    @Test
    func withdrawing_amount_is_added_to_the_transaction_history() {
        let bankAccount = BankAccount(accountNumber: "123456", balance: 500)
        
        try? bankAccount.withdraw(amount: 100, withdrawType: .check)
        
        let transactions = bankAccount.getTransactions()
        
        #expect(
            bankAccount.getTransactions().count == 1,
            "Transactions count was not increated after deposit."
        )
        #expect(transactions[0].amount == 100, "First transaction's amount is not matching.")
        #expect(
            transactions[0].type == .withdraw,
            "First transaction's type is not matching."
        )
    }
}

/*
 NOTE:
 
 1. How to structure a test?
 Ans: Use the AAA format/pattern. It stands for Arrange, Act & Assert.
 */
