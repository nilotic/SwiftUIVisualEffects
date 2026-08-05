//
//  Ripple.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct Ripple: Identifiable, Sendable {
    var id = UUID()
    var origin: CGPoint = .zero
    var startDate: Date = .now
}

extension Ripple: CustomStringConvertible {

    var description: String {
        "\(id) \(origin) \(startDate)"
    }
}

extension Ripple: CustomDebugStringConvertible {

    var debugDescription: String {
        description
    }
}

extension Ripple: Hashable {

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

extension Ripple: Equatable {

    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.id == rhs.id
    }
}
