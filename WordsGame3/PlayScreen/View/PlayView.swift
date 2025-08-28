//
//  PlayView.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import SwiftUI

struct PlayView:View {
    @EnvironmentObject var viewModel:ViewModel
    @State private var start:Bool = false
    var body: some View {
        VStack {
            if !start {
                ButtonView(name: "Start") {
                    start.toggle()
                }
            }else {
                ProgressBarView()
                    .padding(.top,30)
                Spacer()
                DelayTextView()
                    .padding(.bottom,30)
                Spacer()
            }
        }
    }
}
//#Preview {
//    PlayView()
//        .environmentObject(ViewModel())
//}
