//
//  Shape+NeoShadow.swift
//  NeoShadow
//
//  Created by Alex Grad <alex@grad.dev> (https://grad.dev) on 18.02.2025.
//

import SwiftUI

extension Shape {
  public func neoShadow(
    style: NeoShadowStyle = .drop,
    color: Color = .black,
    brightness: Double = 0.1,
    elevation: Double = 0.15,
    azimuth: Angle = .degrees(60),
    distance: Double = 120,
    layerCount: Int = 6
  ) -> some View {
    GeometryReader { geometry in
      let shadows = generateLayers(
        style: style,
        color: color,
        brightness: brightness,
        elevation: elevation,
        azimuth: azimuth,
        distance: distance,
        layerCount: layerCount,
        size: geometry.size
      )

      ForEach(shadows, id: \.self) { shadow in
        self
          .fill(
            Color(red: 0, green: 1, blue: 0)
              .shadow(
                style == .drop
                  ? .drop(
                    color: .black.opacity(shadow.opacity),
                    radius: shadow.radius,
                    x: shadow.x,
                    y: shadow.y
                  )
                  : .inner(
                    color: .black.opacity(shadow.opacity),
                    radius: shadow.radius,
                    x: shadow.x,
                    y: shadow.y
                  )
              )
          )
          .colorEffect(
            ShaderLibrary.bundle(.module).neoShadow(.color(color))
          )
      }
    }
  }
}

#Preview {
  VStack(spacing: 64) {
    let shape = RoundedRectangle(
      cornerRadius: 16,
      style: .continuous
    )
    
    shape
      .fill(.white)
      .frame(width: 200, height: 200)
      .overlay {
        shape
          .neoShadow(
            style: .inner,
            color: .black,
            brightness: 0.05,
            elevation: 0.10,
            azimuth: .degrees(60),
            distance: 120,
            layerCount: 6
          )
      }

    shape
      .fill(.white)
      .frame(width: 200, height: 200)
      .background {
        shape
          .neoShadow(
            style: .drop,
            color: .black,
            brightness: 0.10,
            elevation: 0.10,
            azimuth: .degrees(60),
            distance: 120,
            layerCount: 6
          )
      }
  }
  .padding(128)
  .background(.white)
}
