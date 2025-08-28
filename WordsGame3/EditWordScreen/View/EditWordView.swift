//
//  EditWordView.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import SwiftUI

struct EditWordView: View {
    //MARK: - Properties
    @Environment(\.managedObjectContext) var managedObjectContext
    @Environment(\.dismiss) var dismiss
    var word:FetchedResults<Word>.Element
    @State private var name:String = ""
    //MARK: - Body
    var body: some View {
        VStack {
            TextFieldView(text:$name)
                .onAppear {
                    name = word.name!
                }
                .padding(.horizontal,10)
                .padding(.bottom,0)
            Divider()
                .padding(.top,0)
                .padding(.horizontal,10)
                .padding(.bottom,30)
            Button {
                DataController().editWord(word: word, name: name, context: managedObjectContext)
                dismiss()
            } label: {
                Text("Submit")
                    .foregroundStyle(.white)
                    .font(.title3)
                    .fontWeight(.bold)
            }
            .padding(.horizontal,50)
            .padding(.vertical,10)
            .background(.black)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .buttonStyle(PlainButtonStyle())
            
        }
    }
}


