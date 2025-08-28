//
//  ListRowView.swift
//  WordsGame3
//
//  Created by MusaIstema on 06.06.2025.
//

import SwiftUI

struct ListRowView: View {
    //MARK: - Properties
    let name:String
    let index:Int
    //MARK: - Body
    var body: some View {
        VStack() {
            Text("\(index + 1). \(name)")
                .font(.title3)
                .fontWeight(.semibold)
        }.frame(maxWidth: .infinity,alignment: .leading)
    }
}

#Preview {
    ListRowView(name:"Word", index:1)
}
