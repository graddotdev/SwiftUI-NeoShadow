//
//  NeoShadow.metal
//  NeoShadow
//
//  Created by Alex Grad <alex@grad.dev> (https://grad.dev) on 18.02.2025.
//

#include <metal_stdlib>
using namespace metal;

[[ stitchable ]]
half4 neoShadow(
    float2 position,
    half4 sourceColor,
    half4 shadowColor
) {
    half opacity = (1 - sourceColor.g / sourceColor.a) * sourceColor.a;
    return half4(shadowColor.rgb * opacity, opacity);
}
