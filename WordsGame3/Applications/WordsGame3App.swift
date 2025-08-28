//
//  WordsGame3App.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import SwiftUI

@main
struct WordsGame3App: App {
    @StateObject private var dataController = DataController()
    @StateObject private var viewModel = ViewModel()
    var body: some Scene {
        WindowGroup {
            MainView()
                .environment(\.managedObjectContext, dataController.container.viewContext)
                .environmentObject(viewModel)
        }
    }
}
