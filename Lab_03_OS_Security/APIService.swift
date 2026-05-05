//
//  APIService.swift
//  Lab_03_OS_Security
//
//  Created by Daniil on 22.04.2026.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case missingToken
    case pinningBlocked
    case invalidLocalData

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Некорректный URL"
        case .missingToken:
            return "Токен не найден"
        case .pinningBlocked:
            return "Соединение заблокировано: certificate pinning обнаружил MITM"
        case .invalidLocalData:
            return "Не удалось прочитать вредные данные"
        }
    }
}

final class APIService {
    static let shared = APIService()
    private init() {}

    private let tokenService = "com.lab3.ios.security"
    private let tokenAccount = "bearer_token"

    func setupTokenIfNeeded() {
        let token = KeychainHelper.shared.readToken(service: tokenService, account: tokenAccount)
        if token == nil {
            KeychainHelper.shared.saveToken(
                "super_secret_token",
                service: tokenService,
                account: tokenAccount
            )
        }
    }

    func getToken() -> String? {
        KeychainHelper.shared.readToken(service: tokenService, account: tokenAccount)
    }

    func fetchRealUser(mitmEnabled: Bool) async throws -> UserDTO {
        setupTokenIfNeeded()

        guard let token = getToken() else {
            throw NetworkError.missingToken
        }

        print("Bearer token: \(token)")

        if mitmEnabled {
            throw NetworkError.pinningBlocked
        }
        
        
        let randomId = Int.random(in: 1...10)
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users/\(randomId)") else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let (data, _) = try await URLSession.shared.data(for: request)
        return try JSONDecoder().decode(UserDTO.self, from: data)
    }

    func loadMaliciousUser() throws -> UserDTO {
        guard let url = Bundle.main.url(forResource: "malicious_user", withExtension: "json") else {
            throw NetworkError.invalidLocalData
        }

        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(UserDTO.self, from: data)
    }
}
