//
//  ParameterSliderView.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct ParameterSliderView: View {

    // MARK: - Value
    // MARK: Public
    let title: String
    let range: ClosedRange<Double>

    @Binding var value: Double


    // MARK: - View
    // MARK: Public
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            titleView
            Slider(value: $value, in: range)
        }
    }

    // MARK: Private
    private var titleView: some View {
        HStack {
            Text(title)
            Spacer()

            Text(value, format: .number.precision(.fractionLength(1)))
                .monospacedDigit()
                .foregroundStyle(.secondary)
        }
    }
}

#if DEBUG
#Preview {
    @Previewable @State var value = 12.0

    ParameterSliderView(title: "Amplitude", range: 1...40, value: $value)
        .padding()
}
#endif
