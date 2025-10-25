//
//  APRService.swift
//  OuluBankR1
//
//  Created by Mohammad Azam on 2/15/25.
//

import Foundation


enum CreditScoreServiceError: LocalizedError {
    case noCreditScoreFound
    case unavailable
    
    var errorDescription: String? {
        switch self {
        case .noCreditScoreFound:
            return NSLocalizedString("No credit score was found for the provided SSN.", comment: "Error message when no credit score is found")
        case .unavailable:
            return NSLocalizedString("Credit score is unavailable or not applicable for given SSN.", comment: "Credit score is unavailable or not applicable for given SSN.")
        }
    }
}

struct APRService {
    
    // is a third party service
    let creditScoreService: CreditScoreServiceProtocol
    
    func getAPR(ssn: String) async throws -> Double {
        
        // check if ssn is valid or not:
        if !ssn.isSSN {
            throw APRServiceError.invalidSSN
        }
        
        // NOTE: we are mocking this crediScoreService and we are not testing it on the account of it being a third party dependency.
        guard let creditScore = try await creditScoreService.getCreditScore(ssn: ssn) else {
            /// thrown when the provided SSN is invalid.
            throw CreditScoreServiceError.noCreditScoreFound
        }
        
        // We are only testing below functionality:
        if let score = creditScore.score {
            if score > 650 {
                return Double.random(in: 1...3)
            } else {
                return Double.random(in: 6...10)
            }
        } else {
            /// thrown when provided SSN is **valid** but doesn't have a credit score. (may be the SSN is of a child or someone with no credit history)
            throw CreditScoreServiceError.unavailable
        }
    }
}


enum APRServiceError: LocalizedError {
    case invalidSSN
    
    var errorDescription: String? {
        switch self {
        case .invalidSSN:
            return NSLocalizedString("Invalid SSN.", comment: "Invalid SSN.")
        }
    }
}
