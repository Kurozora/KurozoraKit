//
//  LibraryEmbed.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 09/12/2026.
//  MIT License
//

import Foundation

/// A root object that stores information about a library embed.
public struct LibraryEmbed: KurozoraItem, IdentityResource, Hashable {
	// MARK: - Properties
	public let id: KurozoraItemID

	public let type: String

	public let href: String

	/// The attributes belonging to the library embed.
	public let attributes: LibraryEmbed.Attributes

	// MARK: - Functions
	public static func == (lhs: LibraryEmbed, rhs: LibraryEmbed) -> Bool {
		return lhs.id == rhs.id
	}

	public func hash(into hasher: inout Hasher) {
		hasher.combine(self.id)
	}
}
