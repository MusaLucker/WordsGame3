//
//  TextFieldView.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import SwiftUI

struct TextFieldView: View {
    //MARK: - Properties
    @State private var  inputText = ""
    @Binding var text:String
    //MARK: - Body
    var body: some View {
        TextField(text: $text, axis: .horizontal) {
            Text("Word")
                .fontWeight(.semibold)
                .foregroundStyle(.black.opacity(0.5))
        }
        .font(.title2)
        .fontWeight(.semibold)
        .foregroundStyle(.black)
        .frame(maxWidth: .infinity)
        .frame(height: 30)
        .padding(.leading,5)
        .padding(.trailing,50)
        .background(.white)
        .autocorrectionDisabled()
        .overlay(alignment:Alignment(horizontal: .trailing, vertical: .center)) {
            Button {
                text = ""
            } label: {
                Image(systemName: "xmark")
                    .font(.title)
                    .fontWeight(.regular)
                    .foregroundStyle(.black.opacity(0.8))
                    .padding(.trailing,15)
                    .opacity(text.isEmpty ? 0 : 1)
                
            }
        }
        .onChange(of:text) { oldValue, newValue in
            if newValue.count <= 20 {
                inputText = newValue
            }else {
                text = inputText
            }
        }
    }
}
