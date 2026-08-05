//
//  TransitionView.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct TransitionView: View {

    // MARK: - Value
    // MARK: Private
    @State private var isVisible = true


    // MARK: - View
    // MARK: Public
    var body: some View {
        contentView
            .padding()
            .navigationTitle("Custom Transition")
            .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Private
    private var contentView: some View {
        VStack(spacing: 34) {
            Toggle("Visible", isOn: $isVisible)
                .padding()
                .background(.regularMaterial, in: .rect(cornerRadius: 18))

            Spacer()
            twirlView
            Spacer()
        }
        .animation(.spring, value: isVisible)
    }

    @ViewBuilder
    private var twirlView: some View {
        if isVisible {
            VStack(spacing: 14) {
                Image(systemName: "sparkles")
                    .font(.system(size: 72))

                Text("Visual Effects")
                    .font(.system(.largeTitle, design: .rounded, weight: .bold))
            }
            .foregroundStyle(.pink.gradient)
            .transition(TwirlTransition())
        }
    }
}

#if DEBUG
#Preview {
    NavigationStack {
        TransitionView()
    }
}
#endif
