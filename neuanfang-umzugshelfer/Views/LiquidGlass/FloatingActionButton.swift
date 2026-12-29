//
//  FloatingActionButton.swift
//  neuanfang: Umzugshelfer
//
//  Created by neuanfang Team on 20.11.25.
//  Copyright © 2025 neuanfang. All rights reserved.
//

import SwiftUI

// MARK: - Floating Action Button

struct FloatingActionButton<Label: View>: View {
    let action: () -> Void
    @ViewBuilder let label: Label

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            label
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)
                .padding(20)
                .background(fabBackground)
                .clipShape(Circle())
                .modifier(FloatingEffect())
        }
        .pressable(isPressed: $isPressed)
    }

    private var fabBackground: some View {
        ZStack {
            Circle()
                .fill(.ultraThinMaterial)
                .blur(radius: 2)
                .opacity(0.8)
            
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Color.blue.opacity(0.5), Color.purple.opacity(0.7)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .opacity(isPressed ? 0.9 : 1.0)
            
            Circle()
                .stroke(
                    LinearGradient(
                        colors: [.white.opacity(0.5), .clear],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 2
                )
                .blur(radius: 1)
        }
    }
}

// MARK: - Floating Effect Modifier

struct FloatingEffect: ViewModifier {
    @State private var isAnimating = false

    func body(content: Content) -> some View {
        content
            .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
            .scaleEffect(isAnimating ? 1.05 : 1.0)
            .animation(
                .easeInOut(duration: 1.5)
                .repeatForever(autoreverses: true),
                value: isAnimating
            )
            .onAppear {
                isAnimating = true
            }
    }
}

// MARK: - Pressable Modifier for FAB

extension View {
    func pressable(isPressed: Binding<Bool>) -> some View {
        self
            .scaleEffect(isPressed.wrappedValue ? 0.95 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.5), value: isPressed.wrappedValue)
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in isPressed.wrappedValue = true }
                    .onEnded { _ in isPressed.wrappedValue = false }
            )
    }
}

#Preview("Floating Action Button") {
    ZStack {
        LinearGradient(
            colors: [Color.gray.opacity(0.1), Color.black.opacity(0.2)],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()

        FloatingActionButton(action: {
            print("FAB Tapped!")
        }) {
            Image(systemName: "plus")
        }
    }
}
