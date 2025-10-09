//
//  OuluBankR1Tests.swift
//  OuluBankR1Tests
//
//  Created by Mohammad Azam on 2/13/25.
//

import Testing
@testable import OuluBankR1

struct BankAccountTests {

    @Test("deposit_amount_using_check_increases_balance")
    func deposit_amount_using_check_increases_balance() {
        let bankAccount = BankAccount(accountNumber: "1223456", balance: 500)
        bankAccount.deposit(amount: 200, depositType: .check)
        
        #expect(bankAccount.getBalance() == 700)
    }
    
    @Test("deposit_amount_using_cash_increases_balance")
    func deposit_amount_using_cash_increases_balance() {
        let bankAccount = BankAccount(accountNumber: "1223456", balance: 500)
        bankAccount.deposit(amount: 200, depositType: .cash)
        
        #expect(bankAccount.getBalance() == 700)
    }
    
}
