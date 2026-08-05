//
//  RippleView.swift
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

import SwiftUI

struct RippleView: View {

    // MARK: - Value
    // MARK: Private
    @State private var ripples = [Ripple]()
    @State private var isPressing = false
    @State private var amplitude = 9.1
    @State private var frequency = 10.7
    @State private var decay = 7.6
    @State private var speed = 605.3

    private let duration: Duration = .seconds(3)

    private var pressGesture: some Gesture {
        DragGesture(minimumDistance: 0)
            .onChanged {
                guard !isPressing else { return }
                isPressing = true

                let ripple = Ripple(origin: $0.location)
                ripples.append(ripple)

                Task {
                    try? await Task.sleep(for: duration)
                    ripples.removeAll { $0 == ripple }
                }
            }
            .onEnded { _ in
                isPressing = false
            }
    }
    
    
    // MARK: - View
    // MARK: Public
    var body: some View {
        ScrollView {
            contentView
                .padding()
        }
        .navigationTitle("Ripple Shader")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Private
    private var contentView: some View {
        VStack(spacing: 24) {
            ripplesView
                .simultaneousGesture(pressGesture)
                .modifier(RippleEffect(ripples: ripples, amplitude: amplitude, frequency: frequency, decay: decay, speed: speed))

            Text("Press anywhere on the card")
                .font(.headline)

            settingsView
        }
    }

    private var ripplesView: some View {
        ZStack {
            LinearGradient(colors: [.indigo, .blue, .cyan, .mint], startPoint: .topLeading, endPoint: .bottomTrailing)

            Circle()
                .fill(.white.opacity(0.22))
                .frame(width: 210)
                .offset(x: 105, y: -100)

            Circle()
                .fill(.black.opacity(0.14))
                .frame(width: 180)
                .offset(x: -120, y: 110)

            VStack(spacing: 12) {
                Image(systemName: "water.waves")
                    .font(.system(size: 64, weight: .semibold))

                Text("SwiftUI × Metal")
                    .font(.system(.title, design: .rounded, weight: .bold))

                Text("Touch-driven layerEffect")
                    .foregroundStyle(.white.opacity(0.8))
            }
            .foregroundStyle(.white)
        }
        .frame(height: 360)
        .clipShape(.rect(cornerRadius: 32, style: .continuous))
        .shadow(radius: 10, y: 6)
        .contentShape(.rect(cornerRadius: 32, style: .continuous))
    }

    private var settingsView: some View {
        GroupBox("Shader Parameters") {
            VStack(spacing: 16) {
                ParameterSliderView(title: "Amplitude", range: 1...40, value: $amplitude)
                ParameterSliderView(title: "Frequency", range: 1...30, value: $frequency)
                ParameterSliderView(title: "Decay", range: 1...20, value: $decay)
                ParameterSliderView(title: "Speed", range: 200...2_000, value: $speed)
            }
            .padding(.top, 8)
        }
    }
}

#if DEBUG
#Preview {
    NavigationStack {
        RippleView()
    }
}
#endif
