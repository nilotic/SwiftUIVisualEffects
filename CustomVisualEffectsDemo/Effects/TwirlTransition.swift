//
//  TwirlTransition.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct TwirlTransition: Transition {

    // MARK: - View
    // MARK: Public
    func body(content: Content, phase: TransitionPhase) -> some View {
        content
            .scaleEffect(phase.isIdentity ? 1 : 0.5)
            .opacity(phase.isIdentity ? 1 : 0)
            .blur(radius: phase.isIdentity ? 0 : 10)
            .rotationEffect(angle(phase: phase))
            .brightness(phase == .willAppear ? 1 : 0)
    }


    // MARK: - Function
    // MARK: Private
    private func angle(phase: TransitionPhase) -> Angle {
        switch phase {
        case .willAppear:   .degrees(360)
        case .didDisappear: .degrees(-360)
        default:            .zero
        }
    }
}
