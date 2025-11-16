//
//  RoundedButton.swift
//  CustomComponentsSwiftUI
//
//  Created by apple on 16/11/25.
//

import SwiftUI

struct RoundedButton: View {
    var title: String
    var color: Color = .blue
    var action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button {
            action()
        } label: {
            Text(title)
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(color)
                .foregroundColor(.white)
                .cornerRadius(14)
                .scaleEffect(isPressed ? 0.96 : 1)
                .animation(.easeOut(duration: 0.15), value: isPressed)
        }
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
    }
}
