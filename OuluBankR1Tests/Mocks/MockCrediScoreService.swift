//
//  MockCrediScoreService.swift
//  OuluBankR1
//
//  Created by Kapilesh Rajput on 24/10/25.
//

import Foundation
@testable import OuluBankR1

struct MockCrediScoreService: CreditScoreServiceProtocol {
    
    func getCreditScore(ssn: String) async throws -> OuluBankR1.CreditScore? {
        
        switch ssn {
        case "123-45-6789": // Good credit score
            return CreditScore(score: 786, lastUpdated: "01/10/2025", reportedBy: "Experian")
            
        case "888-69-4321": // Bad credit score
            return CreditScore(score: 550, lastUpdated: "01/10/2025", reportedBy: "Experian")
        
        case "111-11-1111": // Bad credit score
            return CreditScore(score: nil, lastUpdated: "01/10/2025", reportedBy: "Experian")
        
        default: // No credit score
            return nil
        }
        
    }
}
