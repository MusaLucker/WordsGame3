//
//  LevelButtonView.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import SwiftUI

struct LevelButtonView: View {
    //MARK: - Properties
    private let cornerRadius:CGFloat = 20
    var label:String
    var completion:()->()
    //MARK: - Body
    var body: some View {
        Button {
            completion()
        } label: {
            Text(label)
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
                .frame(width:230,height:50)
                .padding(5)
                .background(.black)
        }
        .buttonStyle(PlainButtonStyle())
        .clipShape(RoundedRectangle(cornerRadius:cornerRadius))
        
    }
}

#Preview {
    LevelButtonView(label:"Button", completion: {})
}
