//
//  ButtonView.swift
//  WordsGame3
//
//  Created by MusaIstema on 06.06.2025.
//

import SwiftUI

struct ButtonView: View {
    //MARK: - Properties
    let name:String
    var completion:()->()
    //MARK: - Body
    var body: some View {
        Button {
            completion()
        } label: {
            Text(name)
                .foregroundStyle(.white)
                .font(.title3)
                .fontWeight(.bold)
                .padding(.horizontal,50)
                .padding(.vertical,10)
                .background(.black)
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    ButtonView(name: "Submit", completion: {})
}
