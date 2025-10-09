//
//  BankAccount.swift
//  OuluBankR1
//
//  Created by Mohammad Azam on 2/13/25.
//

import Foundation
        
// create BankAccount class 

class BankAccount {
    private var balance: Double = 0.0
    private let accountNumber: String
    
    init(accountNumber: String, balance: Double) {
        self.accountNumber = accountNumber
        self.balance = balance
    }
    
    public func deposit(amount: Double, depositType: DepositType) {
        guard amount > 0 else { return }
        
        switch depositType {
        case .check, .cash:
            self.balance += amount
        case .transfer:
            print("Do nothing!")
        }
        
    }
    
    public func getBalance() -> Double {
        return self.balance
    }
}

enum DepositType {
    case cash, check, transfer
}
