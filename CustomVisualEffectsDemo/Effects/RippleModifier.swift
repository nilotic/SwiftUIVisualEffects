//
//  RippleModifier.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct RippleModifier {

    // MARK: - Value
    // MARK: Public
    let ripples: [Ripple]
    let date: Date
    let amplitude: Double
    let frequency: Double
    let decay: Double
    let speed: Double

    // MARK: Private
    private var shader: Shader {
        ShaderLibrary.Ripple(.floatArray(origins), .floatArray(elapsedTimes), .float(amplitude), .float(frequency), .float(decay), .float(speed))
    }

    private var origins: [Float] {
        ripples.flatMap { [Float($0.origin.x), Float($0.origin.y)] }
    }

    private var elapsedTimes: [Float] {
        ripples.map { Float(date.timeIntervalSince($0.startDate)) }
    }
}

extension RippleModifier: ViewModifier {

    func body(content: Content) -> some View {
        content.visualEffect { view, _ in
            view.layerEffect(shader, maxSampleOffset: CGSize(width: amplitude, height: amplitude), isEnabled: !ripples.isEmpty)
        }
    }
}
