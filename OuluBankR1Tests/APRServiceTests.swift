//
//  APRServiceTests.swift
//  OuluBankR1Tests
//
//  Created by Mohammad Azam on 2/15/25.
//

import Testing
@testable import OuluBankR1

struct APRServiceTests {
    
    @Test(arguments: [("123-45-6789", 1.0...3.0), ("888-69-4321", 6.0...10.0)])
    func apr_is_in_valid_range_for_valid_ssn(params: (String, ClosedRange<Double>)) async throws {
        let (ssn, expectedAPRRange) = params
        
        let aprService = APRService(creditScoreService: MockCrediScoreService())
        let apr = try await aprService.getAPR(ssn: ssn)
        
        #expect(expectedAPRRange.contains(apr))
    }
    
    @Test
    func apr_calculation_results_in_credit_score_unavailble_error_for_ssn_with_no_credit_score() async {
        let ssn = "111-11-1111"
        let aprService = APRService(creditScoreService: MockCrediScoreService())
        
        await #expect(
            throws: CreditScoreServiceError.unavailable
            , "Error not thrown even though credit score is not found for valid SSN: \(ssn).") {
                try await aprService.getAPR(ssn: ssn)
            }
    }
    
    @Test(arguments: ["222-22-2222", "122-2343-35", "1111-22-111"])
    func apr_calculation_results_in_no_credit_score_found_error_for_invalid_ssn(ssn: String) async {
        let aprService = APRService(creditScoreService: MockCrediScoreService())
        
        await #expect(
            throws: CreditScoreServiceError.noCreditScoreFound
            , "Error not thrown even though credit score is not found for invalid SSN: \(ssn).") {
                try await aprService.getAPR(ssn: ssn)
            }
    }
}
