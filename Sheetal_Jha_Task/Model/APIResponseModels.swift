//
//  APIResponseModels.swift
//  Sheetal_Jha_Task
//
//  Created by Sheetal Jha on 30/10/25.
//

import Foundation

struct HoldingsResponse: Codable {
    let data: HoldingsData
}

struct HoldingsData: Codable {
    let userHolding: [Holding]
}
