//
//  ListWordsView.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import SwiftUI
import CoreData

struct ListWordsView: View {
    //MARK: - Properties
    @State private var isShowAddWordView:Bool = false
    @Environment(\.managedObjectContext) var managedObjectContext
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name, order:.reverse)]) var word:FetchedResults<Word>
    //MARK: - Body
    var body: some View {
        NavigationStack {
            VStack(alignment:.leading) {
                HStack {
                    Text("Total words: \(totalWords())")
                        .foregroundStyle(.gray)
                        .padding(.horizontal,20)
                    Spacer()
                    Button {
                        isShowAddWordView.toggle()
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                    }
                    .padding(.trailing,30)
                    .buttonStyle(PlainButtonStyle())
                }
                List {
                    ForEach(word) { word in
                        NavigationLink(destination:EditWordView(word:word)) {
                            HStack {
                                VStack {
                                    Text(word.name!)
                                        .font(.title3)
                                        .fontWeight(.semibold)
                                }
                            }
                        }
                    }
                    .onDelete(perform: deleteWord)
                }
                .listStyle(.plain)
                .environment(\.defaultMinListRowHeight, 60)
            }
            .navigationTitle("Words")
            .sheet(isPresented: $isShowAddWordView) {
                AddWordView()
            }
            
        }
        
    }
    //MARK: - Funcs
    private func deleteWord(offsets:IndexSet) {
        withAnimation {
            offsets.map{ word[$0] }.forEach(managedObjectContext.delete)
            DataController().save(context: managedObjectContext)
        }
    }
    private func totalWords() -> Int {
        return word.count
    }
}

#Preview {
    ListWordsView()
}
