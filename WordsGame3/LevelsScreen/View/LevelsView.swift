//
//  LevelsView.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import SwiftUI

struct LevelsView: View {
    //MARK: - Properties
    @EnvironmentObject var viewModel:ViewModel
    @Binding var show:Int
    //MARK: - Body
    var body: some View {
        VStack(spacing:30) {
            Text("Level")
                .font(.title)
                .fontWeight(.semibold)
                .foregroundStyle(.black)
            LevelButtonView(label: "Easy") {
                viewModel.choose(level: .easy)
                show = 0
            }
            LevelButtonView(label: "Normal") {
                viewModel.choose(level: .normal)
                show = 0
            }
            LevelButtonView(label: "Hard") {
                viewModel.choose(level: .hard)
                show = 0
            }
        
        }
    }
}
//#Preview {
//    LevelsView()
//}

