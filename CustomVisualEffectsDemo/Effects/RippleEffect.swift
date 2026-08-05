//
//  RippleEffect.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct RippleEffect {

    // MARK: - Value
    // MARK: Public
    let ripples: [Ripple]
    var amplitude = 9.1
    var frequency = 10.7
    var decay = 7.6
    var speed = 605.3
}

extension RippleEffect: ViewModifier {

    func body(content: Content) -> some View {
        TimelineView(.animation(paused: ripples.isEmpty)) { timeline in
            content.modifier(RippleModifier(ripples: ripples, date: timeline.date, amplitude: amplitude, frequency: frequency, decay: decay, speed: speed))
        }
    }
}
