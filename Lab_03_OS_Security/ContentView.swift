//
//  ContentView.swift
//  Lab_03_OS_Security
//
//  Created by Daniil on 22.04.2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @StateObject private var viewModel = ContentViewModel()

    @Query(sort: \StoredUser.createdAt, order: .reverse)
    private var savedUsers: [StoredUser]

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Лабораторная работа №3")
                    .font(.title2)
                    .bold()

                Toggle("Включить MITM атаку", isOn: $viewModel.mitmEnabled)
                    .padding(.horizontal)

                Button("Загрузить") {
                    Task {
                        await viewModel.loadData(modelContext: modelContext)
                    }
                }
                .buttonStyle(.borderedProminent)

                Text(viewModel.statusText)
                    .font(.headline)

                Text(viewModel.tokenText)
                    .font(.footnote)
                    .padding(.horizontal)

                ScrollView {
                    Text(viewModel.outputText)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                }
                .frame(maxHeight: 220)
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)

                Divider()

                Text("История загрузок (SwiftData)")
                    .font(.headline)

                List(savedUsers) { user in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(user.name)
                            .font(.headline)

                        Text("Email: \(user.email)")
                        Text("Username: \(user.username)")
                        Text("Источник: \(user.isMalicious ? "MALICIOUS" : "REAL")")
                        Text("Дата: \(user.createdAt.formatted(date: .abbreviated, time: .standard))")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding()
            .navigationTitle("MITM Demo")
        }
    }
}
