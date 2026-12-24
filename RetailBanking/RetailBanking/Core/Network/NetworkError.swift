//
//  NetworkError.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case serverError(Int)
    case decodingError
    case unknown

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL."

        case .invalidResponse:
            return "Invalid server response."

        case .serverError(let code):
            return "Server error: \(code)"

        case .decodingError:
            return "Unable to process server data."

        case .unknown:
            return "Something went wrong."
        }
    }
}
