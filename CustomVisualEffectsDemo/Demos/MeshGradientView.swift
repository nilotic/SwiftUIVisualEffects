//
//  MeshGradientView.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct MeshGradientView: View {

    // MARK: - Value
    // MARK: Private
    @State private var isAnimated = false

    private let points: [SIMD2<Float>] = [[0, 0],   [0.5, 0],   [1, 0],
                                          [0, 0.5], [0.5, 0.5], [1, 0.5],
                                          [0, 1],   [0.5, 1],   [1, 1]]

    private let animatedPoints: [SIMD2<Float>] = [[0, 0],       [0.38, 0.08], [1, 0],
                                                  [0.04, 0.58], [0.76, 0.28], [0.94, 0.63],
                                                  [0, 1],       [0.58, 0.9],  [1, 1]]

    private let colors: [Color] = [.indigo, .purple, .pink,
                                   .blue,   .cyan,   .orange,
                                   .mint,   .green,  .yellow]


    // MARK: - View
    // MARK: Public
    var body: some View {
        contentView
            .padding()
            .navigationTitle("Mesh Gradient")
            .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Private
    private var contentView: some View {
        VStack(spacing: 24) {
            MeshGradient(width: 3, height: 3, points: isAnimated ? animatedPoints : points, colors: colors)
                .frame(height: 460)
                .clipShape(.rect(cornerRadius: 32))
                .shadow(radius: 12, y: 8)

            animationButton
        }
    }

    private var animationButton: some View {
        Button(isAnimated ? "Reset Mesh" : "Animate Mesh") {
            withAnimation(.easeInOut(duration: 1.4)) {
                isAnimated.toggle()
            }
        }
        .buttonStyle(.borderedProminent)
    }
}

#if DEBUG
#Preview {
    NavigationStack {
        MeshGradientView()
    }
}
#endif
