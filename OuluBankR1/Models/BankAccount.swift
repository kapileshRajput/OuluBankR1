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
    
    init(accountNumber: String, balance: Double) {
        self.accountNumber = accountNumber
        self.balance = balance
    }
    
    public func deposit(amount: Double, depositType: DepositType) throws {
        guard amount > 0 else {
            throw BankAccountError.invalidAmount
        }
        
        let transferFeePercentage: Double = 0.02 // 2%
        
        switch depositType {
        case .check, .cash:
            self.balance += amount
            
        case .transfer:
            let amountAfterFee = amount - (amount * transferFeePercentage) // [ depositeAmount - transferFee ]
            self.balance += amountAfterFee
        }
    }
    
    public func getBalance() -> Double {
        return self.balance
    }
}

enum DepositType {
    case cash, check, transfer
}


enum BankAccountError: Error {
    case invalidAmount
}
