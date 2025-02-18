//
//  LayerGenerator.swift
//  NeoShadow
//
//  Created by Alex Grad <alex@grad.dev> (https://grad.dev) on 18.02.2025.
//

import SwiftUI

func generateLayers(
  style: NeoShadowStyle,
  color: Color,
  brightness: Double,
  elevation: Double,
  azimuth: Angle,
  distance: Double,
  layerCount: Int,
  size: CGSize
) -> [NeoShadowLayer] {
  let longestSide = max(size.width, size.height)
  let factor = longestSide / 100
  let scale = distance * factor
  let radiusRatio = max(scale / 100, 0.05)

  var shadows: [NeoShadowLayer] = []

  for i in 0..<layerCount {
    let easeOpacity = easeCubicInOut(normalize(i, 0, layerCount))
    let opacity = round(brightness - brightness * easeOpacity, 2)

    let easeOffset = easeQuadIn(normalize(i, 0, layerCount)) * 5
    let x = round(cos(azimuth.radians) * scale * elevation * easeOffset, 0)
    let y = round(sin(azimuth.radians) * scale * elevation * easeOffset, 0)

    let easeRadius = easeQuadOut(normalize(i, 0, layerCount))
    let radius = round(50 * radiusRatio * easeRadius * elevation, 0)

    shadows.append(
      NeoShadowLayer(
        opacity: opacity,
        radius: radius,
        x: x,
        y: y
      ))
  }

  return shadows.filter { !($0.radius == 0 && $0.x == 0 && $0.y == 0) }
}
