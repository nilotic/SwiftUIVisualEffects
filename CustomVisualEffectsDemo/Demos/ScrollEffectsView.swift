//
//  ScrollEffectsView.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct ScrollEffectsView: View {

    // MARK: - Value
    // MARK: Private
    private let items = [ScrollEffectItem(name: "Mountain", symbolName: "mountain.2.fill", color: .indigo),
                         ScrollEffectItem(name: "Ocean", symbolName: "water.waves", color: .blue),
                         ScrollEffectItem(name: "Forest", symbolName: "tree.fill", color: .green),
                         ScrollEffectItem(name: "Sunset", symbolName: "sunset.fill", color: .orange)]


    // MARK: - View
    // MARK: Public
    var body: some View {
        contentView
            .padding(.vertical)
            .navigationTitle("Scroll Effects")
            .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Private
    private var contentView: some View {
        VStack(alignment: .leading, spacing: 28) {
            Text("Rotation transition")
                .font(.headline)
                .padding(.horizontal)

            rotationSection

            Text("Parallax transition")
                .font(.headline)
                .padding(.horizontal)

            parallaxSection
        }
    }

    private var rotationSection: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 22) {
                ForEach(items) {
                    ScrollEffectItemView(data: $0)
                        .containerRelativeFrame(.horizontal, count: 1, spacing: 22)
                        .scrollTransition(axis: .horizontal) { content, phase in
                            content
                                .rotationEffect(.degrees(phase.value * 5))
                                .scaleEffect(phase.isIdentity ? 1 : 0.9)
                                .offset(y: phase.isIdentity ? 0 : 14)
                        }
                }
            }
            .scrollTargetLayout()
        }
        .contentMargins(.horizontal, 34)
        .scrollTargetBehavior(.paging)
        .scrollIndicators(.hidden)
    }

    private var parallaxSection: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 16) {
                ForEach(items) {
                    ScrollEffectItemView(data: $0)
                        .scrollTransition(axis: .horizontal) { content, phase in
                            content.offset(x: phase.value * -120)
                        }
                        .containerRelativeFrame(.horizontal)
                        .clipShape(.rect(cornerRadius: 30))
                }
            }
            .scrollTargetLayout()
        }
        .contentMargins(.horizontal, 32)
        .scrollTargetBehavior(.paging)
        .scrollIndicators(.hidden)
    }
}

#if DEBUG
#Preview {
    NavigationStack {
        ScrollEffectsView()
    }
}
#endif
