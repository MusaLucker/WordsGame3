//
//  AddView.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import SwiftUI

struct AddWordView:View {
    //MARK: - Properties
    @Environment(\.managedObjectContext) var managedObjectContext
    @Environment(\.dismiss) var dismiss
    @State private var name:String = ""
    //MARK: - Body
    var body: some View {
        VStack {
            TextFieldView(text:$name)
                .padding(.horizontal,10)
                .padding(.bottom,0)
            Divider()
                .padding(.top,0)
                .padding(.horizontal,10)
                .padding(.bottom,30)
            ButtonView(name: "Submit") {
                if !name.isEmpty {
                    DataController().addWord(name: name, context: managedObjectContext)
                }
                dismiss()
            }
            
        }
    }
}

#Preview {
    AddWordView()
}
