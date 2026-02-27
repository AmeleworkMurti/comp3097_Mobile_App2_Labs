//
//  ContentView.swift
//  lab7
//
//  Created by Amelework Murti on 2026-02-27.
//

import SwiftUI

//  Routes for NavigationStack
enum Route: Hashable {
    case detail(String)
    case info
}

struct ContentView: View {
    @State private var path = NavigationPath()

    // example items is book titles
    private let items = [
        "Atomic Habits",
        "The Alchemist",
        "Deep Work",
        "Educated",
        "The Pragmatic Programmer"
    ]

    var body: some View {
        NavigationStack(path: $path) {
            HomeView(items: items, path: $path)
                .navigationTitle("Home")
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .detail(let title):
                        DetailView(title: title, path: $path)
                    case .info:
                        InfoView(path: $path)
                    }
                }
        }
    }
}

//  Home Screen
struct HomeView: View {
    let items: [String]
    @Binding var path: NavigationPath

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Welcome")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Tap the book title to see details.")
                .foregroundStyle(.secondary)

            List(items, id: \.self) { item in
                Button {
                    path.append(Route.detail(item))   // Navigate to Detail Screen with data
                } label: {
                    Text(item)
                }
            }
        }
        .padding(.top, 8)
    }
}

// Detail Screen
struct DetailView: View {
    let title: String
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 20) {
            Text(title)
                .font(.title)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)

            Text("This is the detail screen for the selected item.")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button {
                path.append(Route.info)              // Navigate to Info Screen
            } label: {
                Text("Go to Info Screen")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
        .navigationTitle("Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Info Screen
struct InfoView: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 18) {
            Text("About This App")
                .font(.title2)
                .fontWeight(.bold)

            Text("This is a simple SwiftUI multi-screen navigation app using NavigationStack. It demonstrates NavigationLink-style navigation and passing data between screens.")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button {
                path = NavigationPath()              // Go back to Home (root)
            } label: {
                Text("Go Back (Home)")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
        .navigationTitle("Info")
        .navigationBarTitleDisplayMode(.inline)
    }
}

//  Preview
#Preview {
    ContentView()
}
