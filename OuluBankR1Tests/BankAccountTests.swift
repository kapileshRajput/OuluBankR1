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
        
        // ACT/ACTION [It is a good practice to make sure that ACT part is only a single line.]
        bankAccount.deposit(amount: 200, depositType: depositType)
        
        // ASSERT [Can be multiple asserts.]
        #expect(bankAccount.getBalance() == 700)
    }
}

/*
 NOTE:
 
 1. How to structure a test?
 Ans: Use the AAA format/pattern. It stands for Arrange, Act & Assert.
 */
