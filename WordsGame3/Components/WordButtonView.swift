//
//  WordButtonView.swift
//  WordsGame3
//
//  Created by MusaIstema on 06.06.2025.
//

import SwiftUI

struct WordButtonView: View {
    //MARK: - Properties
    let name:String
    let completion:()->()
    //MARK: - Body
    var body: some View {
        Button {
            completion()
        } label: {
            Text(name)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundStyle(.black)
                .padding(.vertical,18)
                .padding(.horizontal,18)
                .overlay(
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(Color.black, lineWidth: 2)
                )
        }
    }
}

#Preview {
    WordButtonView(name:"Word 1",completion: {})
}
