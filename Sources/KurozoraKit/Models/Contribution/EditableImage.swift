//
//  EditableImage.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// An image of an entry people can edit.
public struct EditableImage: Codable, Sendable, Hashable {
	// MARK: - Properties
	/// The identifier of the image.
	public let uuid: String

	/// The link to the image.
	public let url: String?

	/// The link to the smallest copy of the image.
	public let thumbnailURL: String?

	/// The size of the image file in bytes.
	public let size: Int?

	/// The type of the image file.
	public let mimeType: String?

	/// The width of the image.
	public let width: Int?

	/// The height of the image.
	public let height: Int?

	/// The average color of the image.
	public let backgroundColor: String?

	/// The primary text color on the image's background.
	public let textColor1: String?

	/// The secondary text color on the image's background.
	public let textColor2: String?

	/// The tertiary text color on the image's background.
	public let textColor3: String?

	/// The quaternary text color on the image's background.
	public let textColor4: String?
}
