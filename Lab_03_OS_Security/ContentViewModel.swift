//
//  ContentViewModel.swift
//  Lab_03_OS_Security
//
//  Created by Daniil on 22.04.2026.
//

import Foundation
import SwiftData

@MainActor
final class ContentViewModel: ObservableObject {
    @Published var outputText: String = "Нажмите кнопку \"Загрузить\""
    @Published var tokenText: String = "Токен: не загружен"
    @Published var statusText: String = "Ожидание"
    @Published var mitmEnabled: Bool = false

    func loadData(modelContext: ModelContext) async {
        APIService.shared.setupTokenIfNeeded()
        tokenText = "Токен: \(APIService.shared.getToken() ?? "не найден")"

        do {
            let user = try await APIService.shared.fetchRealUser(mitmEnabled: mitmEnabled)

            let stored = StoredUser(
                id: user.id,
                name: user.name,
                username: user.username,
                email: user.email,
                phone: user.phone ?? "-",
                website: user.website ?? "-",
                isMalicious: false
            )

            modelContext.insert(stored)
            try? modelContext.save()

            statusText = "Загружены реальные данные"
            outputText = """
            ID: \(stored.id)
            Name: \(stored.name)
            Username: \(stored.username)
            Email: \(stored.email)
            Phone: \(stored.phone)
            Website: \(stored.website)
            Source: REAL API
            """
        } catch {
            if mitmEnabled {
                do {
                    let fake = try APIService.shared.loadMaliciousUser()

                    let stored = StoredUser(
                        id: fake.id,
                        name: fake.name,
                        username: fake.username,
                        email: fake.email,
                        phone: fake.phone ?? "-",
                        website: fake.website ?? "-",
                        isMalicious: true
                    )

                    modelContext.insert(stored)
                    try? modelContext.save()

                    statusText = "MITM обнаружен, реальное соединение заблокировано"
                    outputText = """
                    Соединение заблокировано certificate pinning.

                    Подменённые данные:
                    ID: \(stored.id)
                    Name: \(stored.name)
                    Username: \(stored.username)
                    Email: \(stored.email)
                    Phone: \(stored.phone)
                    Website: \(stored.website)
                    Source: MALICIOUS JSON
                    """
                } catch {
                    statusText = "Ошибка"
                    outputText = error.localizedDescription
                }
            } else {
                statusText = "Ошибка загрузки"
                outputText = error.localizedDescription
            }
        }
    }
}
