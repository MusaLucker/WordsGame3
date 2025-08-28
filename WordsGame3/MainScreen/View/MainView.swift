//
//  ContentView.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import SwiftUI

struct MainView: View {
    //MARK: - Properties
    @EnvironmentObject var viewModel:ViewModel
    @State private var selectedTab:Int = 0
    @State private var show:Bool = false
    //MARK: - Body
    var body: some View {
        if !show {
            LottieView(fileName: "word", isEnabled: true) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    show.toggle()
                }
            }
            .frame(width: 250,height: 250)
        } else {
            
            TabView(selection:$selectedTab) {
                PlayView()
                    .tabItem {
                        VStack {
                            Image(systemName: "play")
                            Text("Play")
                        }
                    }
                ListWordsView()
                    .tabItem {
                        VStack {
                            Image(systemName: "list.bullet")
                            Text("Words")
                        }
                    }
                LevelsView(show:$selectedTab)
                    .tabItem {
                        VStack {
                            Image(systemName: "square.circle.fill")
                            Text("Levels")
                        }
                    }
            }
            .tabViewStyle(backgroundColor: .white,selectedItemColor: .black,badgeColor: .red)
            .onAppear {
                selectedTab = 0
            }
        }
    }
    
}

#Preview {
    MainView()
        .environmentObject(ViewModel())
}
