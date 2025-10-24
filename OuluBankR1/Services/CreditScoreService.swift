//
//  CreditScoreService.swift
//  OuluBankR1
//
//  Created by Mohammad Azam on 2/15/25.
//

import Foundation

// CANNOT CHANGE THIS CODE
struct CreditScore: Decodable {
    let score: Int?
    let lastUpdated: String
    let reportedBy: String
}

struct CreditScoreService {
    
    func getCreditScore(ssn: String) async throws -> CreditScore? {
           let (data, _) = try await URLSession.shared.data(from: URL(string: "https://island-bramble.glitch.me/api/credit-score/\(ssn)")!)
           let creditScore = try JSONDecoder().decode(CreditScore.self, from: data)
           return creditScore
    }
}
// END OF CANNOT CHANGE THIS CODE


// NOTE: We are creating & making CreditScoreService conform to this Protocol so, we can mock the CreditScoreService's "getCreditScore" method. That way we don't have to test this CreditScoreService (which is a third party dependency) of our own APRService and only focus on testing our own APRService.
protocol CreditScoreServiceProtocol {
    func getCreditScore(ssn: String) async throws -> CreditScore?
}


extension CreditScoreService: CreditScoreServiceProtocol { }
