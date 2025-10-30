//
//  NetworkServiceProtocol.swift
//  Sheetal_Jha_Task
//
//  Created by Sheetal Jha on 30/10/25.
//

import Foundation

protocol NetworkServiceProtocol {
    func fetchHoldings(completion: @escaping (Result<[Holding], Error>) -> Void)
}
