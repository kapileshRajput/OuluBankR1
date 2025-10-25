//
//  APRServiceCreditScoreServiceTests.swift
//  OuluBankR1Tests
//
//  Created by Mohammad Azam on 2/15/25.
//

import Testing
@testable import OuluBankR1

struct APRServiceCreditScoreServiceTests {
    
    @Test
    func apr_service_calls_get_credit_score_on_credit_score_service() async throws {
        let validSSN = "123-45-6789"
        
        var mockCreditScoreService = MockCrediScoreService()
        
        try await confirmation("", expectedCount: 1) { confirmation in
            
            mockCreditScoreService.onGetCreditScore = { ssn in
                confirmation()
                return CreditScore(score: 700, lastUpdated: "02/10/2025", reportedBy: "Experian")
            }
            
            let aprService = APRService(
                creditScoreService: mockCreditScoreService
            )
            
            let _ = try await aprService.getAPR(ssn: validSSN)
        }
    }
    
    @Test
    func apr_service_does_not_call_get_credit_score_with_invalid_ssn() async throws {
        var mockCreditScoreService = MockCrediScoreService()
        
        await confirmation("APR service called getCreditScore even with invalid SSN", expectedCount: 0) { confirmation in
            mockCreditScoreService.onGetCreditScore = { ssn in
                confirmation()
                return CreditScore(score: 700, lastUpdated: "02/10/2025", reportedBy: "Experian")
            }
            
            let aprService = APRService(
                creditScoreService: mockCreditScoreService
            )
            let _ = try? await aprService.getAPR(ssn: "abc-123-xyz")
        }
    }
}
