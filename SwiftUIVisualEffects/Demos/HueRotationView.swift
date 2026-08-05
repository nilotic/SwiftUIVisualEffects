//
//  HueRotationView.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct HueRotationView: View {

    // MARK: - Value
    // MARK: Private
    private let count = 14


    // MARK: - View
    // MARK: Public
    var body: some View {
        ScrollView {
            contentView
                .padding()
        }
        .navigationTitle("Hue Rotation")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Private
    private var contentView: some View {
        LazyVStack(spacing: 18) {
            ForEach(0..<count, id: \.self) { index in
                RoundedRectangle(cornerRadius: 24)
                    .fill(.purple)
                    .frame(height: 130)
                    .overlay {
                        Text("Card \(index + 1)")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                    }
                    .visualEffect { content, proxy in
                        content.hueRotation(.degrees(proxy.frame(in: .global).origin.y / 7))
                    }
            }
        }
    }
}

#if DEBUG
#Preview {
    NavigationStack {
        HueRotationView()
    }
}
#endif
