//
//  Ripple.metal
//
//  Created by Den Jo on 8/5/26.
//  Copyright © nilotic Inc. All rights reserved.
//

#include <metal_stdlib>
#include <SwiftUI/SwiftUI.h>
using namespace metal;

[[ stitchable ]] half4 Ripple(float2 position, SwiftUI::Layer layer, device const float *origins, int originCount, device const float *elapsedTimes, int elapsedTimeCount, float amplitude, float frequency, float decay, float speed) {
    int rippleCount = min(originCount / 2, elapsedTimeCount);
    float2 offset = float2(0.0);
    float highlight = 0.0;

    for (int index = 0; index < rippleCount; index++) {
        float2 direction = position - float2(origins[2 * index], origins[2 * index + 1]);
        float originDistance = length(direction);
        float time = elapsedTimes[index] - originDistance / speed;

        if (originDistance < 1e-4 || time <= 0.0) {
            continue;
        }

        float rippleAmount = amplitude * sin(frequency * time) * exp(-decay * time);

        offset += rippleAmount * normalize(direction);
        highlight += 0.3 * (rippleAmount / amplitude);
    }

    half4 color = layer.sample(position + offset);
    color.rgb += half3(highlight) * color.a;
    return color;
}
