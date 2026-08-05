//
//  ContentView.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct ContentView: View {

    // MARK: - View
    // MARK: Public
    var body: some View {
        NavigationStack {
            contentView
                .navigationTitle("Visual Effects")
        }
    }

    // MARK: Private
    private var contentView: some View {
        List {
            effectsSectionView
        }
    }

    private var effectsSectionView: some View {
        Section("WWDC24\nCreate custom visual effects with SwiftUI") {
            NavigationLink("Ripple Metal Shader") {
                RippleView()
            }

            NavigationLink("Scroll Effects") {
                ScrollEffectsView()
            }

            NavigationLink("Visual Effect Hue Rotation") {
                HueRotationView()
            }

            NavigationLink("Mesh Gradient") {
                MeshGradientView()
            }

            NavigationLink("Custom Transition") {
                TransitionView()
            }
        }
    }
}

#if DEBUG
#Preview {
    ContentView()
}
#endif
