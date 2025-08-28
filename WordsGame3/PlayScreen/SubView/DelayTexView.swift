//
//  DelayTexView.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import SwiftUI
import Combine

struct DelayTextView: View {
    //MARK: - Properties
    @EnvironmentObject var viewModel:ViewModel
    @FetchRequest(sortDescriptors:[]) private var word:FetchedResults<Word>
    @State private var timer = Timer.publish(every: 3, on: .main, in: .common)
    @State private var wordName:String = ""
    @State private var shuffledWords: ArraySlice<FetchedResults<Word>.Element> = []
    @State private var connectedTimer: Cancellable? = nil
    @State private var totalValue:Int = 4
    @State private var currentValue:Int = 0
    @State private var showCheckView:Bool = false
    @State private var shuffledForCheckView:[FetchedResults<Word>.Element] = []
    //MARK: - Body
    var body: some View {
        NavigationStack {
            VStack {
                Text(wordName)
                    .font(.title3)
                    .fontWeight(.semibold)
            }
            .onReceive(timer) { _ in
                if currentValue < totalValue {
                    currentValue += 1
                    self.wordName = self.shuffledWords[currentValue].name ?? ""
                    viewModel.fistAdd(wordName: wordName)
                }else {
                    self.cancelTimer()
                    self.shuffledForCheckView = self.shuffledWords.shuffled()
                    showCheckView = true

                    
                }
            }
            .onAppear {
                viewModel.refreshFirstAndSecond()
                self.totalValue = viewModel.currentLevel.rawValue
                self.shuffledWords  = self.word.shuffled().choose(totalValue + 1)
                self.wordName = self.shuffledWords[currentValue].name ?? ""
                viewModel.fistAdd(wordName: wordName)
                self.currentValue = 0
                self.restartTimer()
                
            }
            .onDisappear {
                self.currentValue = 0
                self.cancelTimer()
            }
            .toolbar(.hidden)
        }
        .fullScreenCover(isPresented: $showCheckView) {
            CheckView(buttons: $shuffledForCheckView)
        }
    }
    //MARK: - Funcs
    func instantiateTimer() {
           self.timer = Timer.publish(every: 3, on: .main, in: .common)
           self.connectedTimer = self.timer.connect()
           return
       }
    func cancelTimer() {
           self.connectedTimer?.cancel()
           return
       }
    func restartTimer() {
           self.cancelTimer()
           self.instantiateTimer()
           return
       }
}

//#Preview {
//    DelayTextView()
//        .environmentObject(ViewModel())
//}
