//
//  ProgressBarView.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//
import SwiftUI
import Combine

struct ProgressBarView: View {
    //MARK: - Properties
    @EnvironmentObject var viewModel:ViewModel
    @State private var  timer = Timer.publish(every: 3, on: .main, in: .common)
    @State private var connectedTimer: Cancellable? = nil
    @State private var totalValue:Double = 4
    @State private var currentValue:Double = 0
    //MARK: - Body
    var body: some View {
        VStack {
            ProgressView(value: currentValue, total:totalValue)
                .tint(.green)
                .onReceive(timer) { _ in
                    if currentValue < totalValue {
                        currentValue += 1
                        print(viewModel.currentLevel.rawValue)
                    }else {
                        self.cancelTimer()
                    }
                }
                .onAppear {
                    self.totalValue = Double(viewModel.currentLevel.rawValue) 
                    self.restartTimer()
                }
                .onDisappear {
                    self.cancelTimer()
                }
        }
    }
    //MARK: - Funcs
    private func instantiateTimer() {
           self.timer = Timer.publish(every: 3, on: .main, in: .common)
           self.connectedTimer = self.timer.connect()
           return
       }
    private func cancelTimer() {
           self.connectedTimer?.cancel()
           return
       }
    private func restartTimer() {
           self.currentValue = 0
           self.cancelTimer()
           self.instantiateTimer()
           return
       }
}

#Preview {
    ProgressBarView()
        .environmentObject(ViewModel())
}
