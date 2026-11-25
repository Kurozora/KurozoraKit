//
//  Media.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 10/08/2020.
//  MIT License
//

import Foundation

/// A root object that stores information about a media resource.
public struct Media: Codable, Sendable {
	// MARK: - Properties
	/// The url of the media.
	public let url: String

	/// The height of the media.
	public let height: Int?

	/// The width of the media.
	public let width: Int?

	/// The background color of the media.
	public let backgroundColor: String?

	/// The primary text color of the media.
	public let textColor1: String?

	/// The secondary text color of the media.
	public let textColor2: String?

	/// The tertiary text color of the media.
	public let textColor3: String?

	/// The quaternary text color of the media.
	public let textColor4: String?

	/// The horizontal focal point of the media in normalized image coordinates `[0, 1]`.
	public let focalX: Double?

	/// The vertical focal point of the media in normalized image coordinates `[0, 1]`.
	public let focalY: Double?

	/// The relationships belonging to the media.
	public let relationships: Media.Relationships?

	// MARK: - Functions
	/// Returns the URL of the smallest sized copy of the image that covers the given size.
	///
	/// - Parameters:
	///    - pixelWidth: The width the image is drawn at in pixels.
	///    - pixelHeight: The height the image is drawn at in pixels.
	///    - collection: The collection the media belongs to.
	///
	/// - Returns: The URL string of the image to load.
	public func urlString(fittingPixelWidth pixelWidth: Double, pixelHeight: Double, in collection: MediaCollection) -> String {
		guard let width = self.width, let height = self.height, width > 0, height > 0, pixelWidth > 0, pixelHeight > 0 else { return self.url }

		let imageWidth = Double(width)
		let imageHeight = Double(height)
		let requiredScale = max(pixelWidth / imageWidth, pixelHeight / imageHeight)

		for box in collection.sizedCopyBoxes where width > box.width || height > box.height {
			let copyScale = min(Double(box.width) / imageWidth, Double(box.height) / imageHeight)

			if copyScale >= requiredScale {
				return self.copyURLString(fittingInside: box) ?? self.url
			}
		}

		return self.url
	}

	/// Returns the URL of the image's sized copy that fits inside the given box.
	///
	/// - Parameter box: The box the copy fits inside.
	///
	/// - Returns: The URL string of the copy.
	private func copyURLString(fittingInside box: (width: Int, height: Int)) -> String? {
		guard var urlComponents = URLComponents(string: self.url), let slashIndex = urlComponents.path.lastIndex(of: "/") else { return nil }

		let path = urlComponents.path
		let directory = path[..<slashIndex]
		let fileName = path[path.index(after: slashIndex)...]
		let baseName = fileName.lastIndex(of: ".").map { fileName[..<$0] } ?? fileName
		urlComponents.path = "\(directory)/conversions/\(baseName)-\(box.width)x\(box.height)bb.webp"

		return urlComponents.string
	}
}
