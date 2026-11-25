//
//  ColorSpace.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 24/11/2026.
//  MIT License
//

#if canImport(CoreGraphics)
import CoreGraphics
#endif

/// The set of available color spaces of an image's colors.
///
/// - Tag: ColorSpace
public enum ColorSpace: Int, Codable, CaseIterable, Sendable {
	// MARK: - Cases
	/// Indicates the colors are in the sRGB color space.
	case sRGB = 0

	/// Indicates the colors are in the Display P3 color space.
	case displayP3 = 1

	/// Indicates the colors are in the Adobe RGB (1998) color space.
	case adobeRGB = 2

	/// Indicates the colors are in the ProPhoto RGB color space.
	case proPhotoRGB = 3

	/// Indicates the colors are in the Rec. 2020 color space.
	case rec2020 = 4

	// MARK: - Properties
	#if canImport(CoreGraphics)
	/// The Core Graphics color space of the colors.
	public var cgColorSpace: CGColorSpace? {
		switch self {
		case .sRGB:
			return CGColorSpace(name: CGColorSpace.sRGB)
		case .displayP3:
			return CGColorSpace(name: CGColorSpace.displayP3)
		case .adobeRGB:
			return CGColorSpace(name: CGColorSpace.adobeRGB1998)
		case .proPhotoRGB:
			return CGColorSpace(name: CGColorSpace.rommrgb)
		case .rec2020:
			return CGColorSpace(name: CGColorSpace.itur_2020)
		}
	}
	#endif

	// MARK: - Initializers
	public init(from decoder: Decoder) throws {
		let container = try decoder.singleValueContainer()
		let rawValue = try container.decode(Int.self)
		self = ColorSpace(rawValue: rawValue) ?? .sRGB
	}
}
