//
//  BankAccount.swift
//  OuluBankR1
//
//  Created by Mohammad Azam on 2/13/25.
//

import Foundation

class BankAccount {
    private var balance: Double = 0.0
    private let accountNumber: String
    private var transactions: [Transaction]
    
    init(accountNumber: String, balance: Double) {
        self.accountNumber = accountNumber
        self.balance = balance
        self.transactions = []
    }
    
    public func deposit(amount: Double, depositType: DepositType) throws {
        guard amount > 0 else {
            throw BankAccountError.invalidAmount
        }
        
        let transferFeePercentage: Double = 0.02 // 2%
        
        var finalAmount: Double = 0.0
        
        switch depositType {
        case .check, .cash:
            finalAmount = amount
            self.balance += amount
            
        case .transfer:
            let amountAfterFee = amount - (amount * transferFeePercentage) // [ depositeAmount - transferFee ]
            finalAmount = amountAfterFee
            self.balance += amountAfterFee
        }
        
        self.addTransaction(type: .deposit, amount: finalAmount)
    }
    
    public func withdraw(amount: Double, withdrawType: WithdrawType) throws {
        guard amount > 0 else {
            throw BankAccountError.invalidAmount
        }
        
        guard amount <= self.balance else {
            let overdraftAmount = amount - self.balance
            let penaltyPercentage: Double = 0.10 // 10% of the overdraft amount balance
            
            let penaltyAmount = overdraftAmount * penaltyPercentage
            
            self.balance -= penaltyAmount
            return
        }
        
        self.balance -= amount
        self.addTransaction(type: .withdraw, amount: amount)
    }
    
    public func getBalance() -> Double {
        return self.balance
    }
    
    public func getTransactions() -> [Transaction] {
        return self.transactions
    }
    
    private func addTransaction(type: TransactionType, amount: Double) {
        let transaction = Transaction(date: Date(), type: type, amount: amount)
        self.transactions.append(transaction)
    }
}

enum DepositType {
    case cash, check, transfer
}

enum WithdrawType {
    case cash, check
}

enum TransactionType {
    case deposit, withdraw
}

enum BankAccountError: Error {
    case invalidAmount
}

struct Transaction {
    let date: Date
    let type: TransactionType
    let amount: Double
}
