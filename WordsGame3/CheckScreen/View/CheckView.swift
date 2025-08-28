//
//  CheckView.swift
//  WordsGame3
//
//  Created by MusaIstema on 06.06.2025.
//

import SwiftUI

struct CheckView:View {
    //MARK: - Properties
    @EnvironmentObject var viewModel:ViewModel
    @Binding var buttons:[FetchedResults<Word>.Element]
    @State private var words:[FetchedResults<Word>.Element] = []
    @State private var showResult:Bool = false
    @State private var isRight:Bool = false
    //MARK: - Body
    var body: some View {
        NavigationStack {
            VStack{
                List {
                    ForEach(0..<words.count, id:\.self) { index in
                        ListRowView(name:words[index].name ?? "", index: index)
                    }
                    .onMove(perform: move)
                }
                .listStyle(.plain)
                .environment(\.defaultMinListRowHeight,65)
                if !buttons.isEmpty {
                    Spacer()
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack {
                            ForEach(buttons, id:\.self) { buttonName in
                                WordButtonView(name: buttonName.name ?? "") {
                                    addListRow(wordName: buttonName)
                                    DispatchQueue.main.async {
                                        self.delete(buttonWord: buttonName.name ?? "")
                                    }
                                }
                                .padding(.vertical,5)
                            }
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                if buttons.isEmpty {
                    ButtonView(name: "Submit") {
                        showResult = true
                    }
                }
            }
            .toolbar(.hidden)
        }
        .fullScreenCover(isPresented: $showResult) {
            ResultView()
        }
    }
    //MARK: - Funcs
    private func move(from source: IndexSet, to destination: Int) {
        words.move(fromOffsets: source, toOffset: destination)
    }
    //Method for deleting the button
    private func delete(buttonWord:String) {
        var foundIndex:Int = 0
        for (index,word) in buttons.enumerated() {
            if word.name == buttonWord {
                foundIndex = index
                break
            }
        }
        self.buttons.remove(at: foundIndex)
    }
    private func addListRow(wordName:FetchedResults<Word>.Element) {
        viewModel.secondAdd(wordName: wordName.name ?? "")
        self.words.append(wordName)
    }
}

