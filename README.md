# CustomVisualEffectsDemo

A SwiftUI playground for the visual effect APIs introduced in WWDC24 — **Create custom visual effects with SwiftUI** (session 10151). Each screen isolates one technique so the code stays small enough to read in one sitting.

## Requirements

- Xcode 16 or later
- iOS 18 or later

## Demos

### Ripple Metal Shader

<img src="Screenshots/ripple.gif" width="300" alt="Ripple Metal shader" />

A stitchable Metal shader distorts the card around the touch point. Pressing again does not restart the previous wave — every ripple keeps its own origin and start date, and the shader sums their displacement in a single `layerEffect` pass.

- [`Ripple.metal`](CustomVisualEffectsDemo/Effects/Ripple.metal) — loops over the active ripples, accumulating displacement and highlight before one `layer.sample()`
- [`RippleEffect`](CustomVisualEffectsDemo/Effects/RippleEffect.swift) — drives the clock with `TimelineView(.animation)`, paused while no ripple is alive
- [`RippleModifier`](CustomVisualEffectsDemo/Effects/RippleModifier.swift) — passes origins and elapsed times as `Shader.Argument.floatArray`
- [`RippleView`](CustomVisualEffectsDemo/Demos/RippleView.swift) — `simultaneousGesture(DragGesture(minimumDistance: 0))` so a ripple starts on touch down without blocking the scroll view

Sliders adjust amplitude, frequency, decay, and speed live.

### Scroll Effects

<img src="Screenshots/scroll-effects.gif" width="300" alt="Scroll transitions" />

Two `scrollTransition` recipes on the same card. The first rotates, scales, and drops the card as it leaves the viewport; the second offsets its content against the scroll direction for a parallax feel.

- [`ScrollEffectsView`](CustomVisualEffectsDemo/Demos/ScrollEffectsView.swift) — `scrollTransition`, `containerRelativeFrame`, `scrollTargetBehavior(.paging)`
- [`ScrollEffectItemView`](CustomVisualEffectsDemo/Demos/View/ScrollEffectItemView.swift)

### Visual Effect Hue Rotation

<img src="Screenshots/hue-rotation.gif" width="300" alt="Geometry driven hue rotation" />

`visualEffect` hands each card its own `GeometryProxy` during layout, so the hue can be derived from the card's position on screen without any state or `onChange` plumbing.

- [`HueRotationView`](CustomVisualEffectsDemo/Demos/HueRotationView.swift)

### Mesh Gradient

<img src="Screenshots/mesh-gradient.gif" width="300" alt="Animated mesh gradient" />

A 3×3 `MeshGradient` animating between two sets of control points. Only the points change — SwiftUI interpolates the mesh.

- [`MeshGradientView`](CustomVisualEffectsDemo/Demos/MeshGradientView.swift)

### Custom Transition

<img src="Screenshots/custom-transition.gif" width="300" alt="Custom twirl transition" />

A custom `Transition` that composes scale, opacity, blur, rotation, and brightness, and reads `TransitionPhase` to spin in one direction on insertion and the other on removal.

- [`TwirlTransition`](CustomVisualEffectsDemo/Effects/TwirlTransition.swift)
- [`TransitionView`](CustomVisualEffectsDemo/Demos/TransitionView.swift)

## Project structure

```
CustomVisualEffectsDemo
├── ContentView.swift
├── CustomVisualEffectsDemoApp.swift
├── Demos
│   ├── HueRotationView.swift
│   ├── MeshGradientView.swift
│   ├── RippleView.swift
│   ├── ScrollEffectsView.swift
│   ├── TransitionView.swift
│   ├── Model
│   │   └── ScrollEffectItem.swift
│   └── View
│       ├── ParameterSliderView.swift
│       └── ScrollEffectItemView.swift
├── Effects
│   ├── Ripple.metal
│   ├── Ripple.swift
│   ├── RippleEffect.swift
│   ├── RippleModifier.swift
│   └── TwirlTransition.swift
└── Util
    └── BindingExtension.swift
```

One meaningful type per file, `Value` / `Function` / `View` section marks, protocol conformances in focused extensions, and previews in a trailing `#if DEBUG` block.

## Build

Open `CustomVisualEffectsDemo.xcodeproj`, pick an iOS 18 simulator, and run.

Command line:

```bash
xcodebuild -project CustomVisualEffectsDemo.xcodeproj -scheme CustomVisualEffectsDemo -sdk iphonesimulator -configuration Debug CODE_SIGNING_ALLOWED=NO build
```

## Credits

Inspired by Apple's WWDC24 session 10151 and sauna1137's Qiita walkthrough.
