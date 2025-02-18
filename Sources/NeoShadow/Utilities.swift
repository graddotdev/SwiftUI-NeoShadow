//
//  Utilities.swift
//  NeoShadow
//
//  Created by Alex Grad <alex@grad.dev> (https://grad.dev) on 18.02.2025.
//

import CoreFoundation

// MARK: - Helper Functions
func normalize(_ value: Int, _ min: Int, _ max: Int) -> Double {
  return Double(value - min) / Double(max - min)
}

func round(_ value: Double, _ decimals: Int) -> Double {
  let multiplier = pow(10.0, Double(decimals))
  return (value * multiplier).rounded() / multiplier
}

// MARK: - Easing Functions
func easeQuadIn(_ x: Double) -> Double {
  return x * x
}

func easeQuadOut(_ x: Double) -> Double {
  return 1 - (1 - x) * (1 - x)
}

func easeCubicInOut(_ x: Double) -> Double {
  return x < 0.5 ? 4 * x * x * x : 1 - pow(-2 * x + 2, 3) / 2
}
