//
//  LottieView.swift
//  WordsGame3
//
//  Created by MusaIstema on 06.06.2025.
//

import SwiftUI
import Lottie
struct LottieView: UIViewRepresentable {
    
    let fileName: String
    let isEnabled: Bool
    var completion:()->Void

    private let animationView = LottieAnimationView()

    func makeUIView(context: UIViewRepresentableContext<LottieView>) -> UIView {
        let view = UIView(frame: .zero)

        animationView.animation = LottieAnimation.named(fileName)
        animationView.contentMode = .scaleAspectFill
        animationView.loopMode = .playOnce
        animationView.configuration.renderingEngine = .specific(.mainThread)
        animationView.play(fromFrame: 0, toFrame: 240) { completed in
            completion()
        }

        animationView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(animationView)

        NSLayoutConstraint.activate([
            animationView.heightAnchor.constraint(equalTo: view.heightAnchor),
            animationView.widthAnchor.constraint(equalTo: view.widthAnchor)
        ])

        return view
    }

    func updateUIView(_ uiView: UIViewType, context: UIViewRepresentableContext<LottieView>) {
        if isEnabled {
            context.coordinator.parent.animationView.play()
        } else {
            context.coordinator.parent.animationView.stop()
        }
    }

    class Coordinator: NSObject {
        var parent: LottieView

        init(_ parent: LottieView) {
            self.parent = parent
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
}
