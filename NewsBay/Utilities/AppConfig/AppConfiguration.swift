//
//  Configurations.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import Foundation

enum AppConfiguration {
    enum Error: Swift.Error {
        case missingKey, invalidValue
    }

    static func value<T>(for key: String) throws -> T where T: LosslessStringConvertible {
        guard let object = Bundle.main.object(forInfoDictionaryKey:key) else {
            throw Error.missingKey
        }

        switch object {
        case let value as T:
            return value
        case let string as String:
            guard let value = T(string) else { fallthrough }
            return value
        default:
            throw Error.invalidValue
        }
    }
}

//MARK: - Server
enum API {
    static var baseURL: URL {
        return URL(string: "https://" + (try! AppConfiguration.value(for: "API_BASE_URL")))!
    }
    
    static var paginationLimit: Int {
        return try! AppConfiguration.value(for: "PAGINATION_LIMIT")
    }
    
    static var searchDebounceDelay: Int {
        return try! AppConfiguration.value(for: "SEARCH_DEBOUNCE_DELAY")
    }
}
