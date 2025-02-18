//
//  Types.swift
//  NeoShadow
//
//  Created by Alex Grad <alex@grad.dev> (https://grad.dev) on 18.02.2025.
//

public enum NeoShadowStyle {
  case drop
  case inner
}

struct NeoShadowLayer: Hashable {
  let opacity: Double
  let radius: Double
  let x: Double
  let y: Double
}
