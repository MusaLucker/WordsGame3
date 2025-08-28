//
//  ViewModel.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//


import SwiftUI

class ViewModel:ObservableObject {
    enum Level:Int {
        case easy = 3
        case normal = 4
        case hard = 7
    }
    @Published var currentLevel:Level = .easy
    @Published var firstWords:[String] = []
    @Published var secondWords:[String] = []
    func choose(level:Level) {
        self.currentLevel = level
        print(self.currentLevel.rawValue)
    }
    func fistAdd(wordName:String) {
        self.firstWords.append(wordName)
    }
    func secondAdd(wordName:String) {
        self.secondWords.append(wordName)
    }
    func refreshFirstAndSecond() {
        self.firstWords = []
        self.secondWords = []
    }
    func check() -> Bool {
        return firstWords == secondWords
    }
}
