//
//  AnswerView.swift
//  WordsGame3
//
//  Created by MusaIstema on 06.06.2025.
//

import SwiftUI

struct ResultView: View {
    //MARK: - Properties
    @EnvironmentObject var viewModel:ViewModel
    private let side:CGFloat = 150
    @State private var isShow:Bool = false
    //MARK: - Body
    var body: some View {
        VStack() {
            LottieView(fileName:viewModel.check() ? "right.json" : "wrong.json", isEnabled: true) {
                //
            }
            .frame(width:side, height:side)
            .offset(y:100)
            Spacer()
            ButtonView(name: "Restart") {
                ViewModel().refreshFirstAndSecond()
                withAnimation {
                    isShow.toggle()
                }
            }
            Spacer()
        }
        .fullScreenCover(isPresented: $isShow, content: {
            MainView()
        })
        .onAppear {
            print(viewModel.firstWords)
            print(viewModel.secondWords)
            print("Current \(viewModel.currentLevel.rawValue)")
        }
    }
}

