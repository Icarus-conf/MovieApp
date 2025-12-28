//
//  Errors.swift
//  MovieApp
//
//  Created by Muhammad Fathy on 28/12/2025.
//

import Foundation

enum APIConfigError: Error, LocalizedError {
    case fileNotFound
    case dataLoadingFailed(underlyingError: Error)
    case decodingFailed(underlyingError: Error)
    
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "File not found"
        case let .dataLoadingFailed(underlyingError):
            return "Failed to load data: \(underlyingError.localizedDescription)"
        case let .decodingFailed(underlyingError):
            return "Failed to decode data: \(underlyingError.localizedDescription)"
        }
    }
}

enum NetworkError: Error, LocalizedError {
    case badURLResponse(underlyingError: Error)
    case missingConfig
    case urlBuildFailed
    
    var errorDescription: String? {
        switch self {
        case .badURLResponse(underlyingError: let error):
            return "Bad URL response: \(error.localizedDescription)"
        case .missingConfig:
            return "Missing configuration"
        case .urlBuildFailed:
            return "Failed to build url"
        }
    }
}
