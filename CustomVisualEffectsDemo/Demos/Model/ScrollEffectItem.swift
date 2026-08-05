//
//  ScrollEffectItem.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct ScrollEffectItem: Sendable {
    var name = ""
    var symbolName = ""
    var color: Color = .clear
}

extension ScrollEffectItem: Identifiable {

    var id: String {
        name
    }
}

extension ScrollEffectItem: CustomStringConvertible {

    var description: String {
        id
    }
}

extension ScrollEffectItem: CustomDebugStringConvertible {

    var debugDescription: String {
        description
    }
}

extension ScrollEffectItem: Hashable {

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

extension ScrollEffectItem: Equatable {

    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.id == rhs.id
    }
}

#if DEBUG
extension ScrollEffectItem {

    static var placeholders: [ScrollEffectItem] {
        [ScrollEffectItem(name: "Mountain", symbolName: "mountain.2.fill", color: .indigo),
         ScrollEffectItem(name: "Ocean", symbolName: "water.waves", color: .blue),
         ScrollEffectItem(name: "Forest", symbolName: "tree.fill", color: .green),
         ScrollEffectItem(name: "Sunset", symbolName: "sunset.fill", color: .orange)]
    }
}
#endif
