//
//  ScrollEffectItemView.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct ScrollEffectItemView: View {

    // MARK: - Value
    // MARK: Public
    let data: ScrollEffectItem


    // MARK: - View
    // MARK: Public
    var body: some View {
        ZStack {
            LinearGradient(colors: [data.color, data.color.opacity(0.45)], startPoint: .topLeading, endPoint: .bottomTrailing)
            contentView
        }
        .frame(maxHeight: 340)
        .clipShape(.rect(cornerRadius: 30, style: .continuous))
    }

    // MARK: Private
    private var contentView: some View {
        VStack(spacing: 18) {
            Image(systemName: data.symbolName)
                .font(.system(size: 72, weight: .medium))

            Text(data.name)
                .font(.largeTitle.bold())
        }
        .foregroundStyle(.white)
    }
}

#if DEBUG
#Preview {
    ScrollEffectItemView(data: ScrollEffectItem(name: "Ocean", symbolName: "water.waves", color: .blue))
        .padding()
}
#endif
