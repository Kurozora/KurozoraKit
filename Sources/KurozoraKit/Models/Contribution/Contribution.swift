//
//  Contribution.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A root object that stores information about a contribution to the catalog.
public struct Contribution: KurozoraItem, IdentityResource, Hashable {
	// MARK: - Properties
	public let id: KurozoraItemID

	public let type: String

	public let href: String

	/// The attributes belonging to the contribution.
	public let attributes: Contribution.Attributes

	/// The relationships belonging to the contribution.
	public let relationships: Contribution.Relationships?

	// MARK: - Functions
	public static func == (lhs: Contribution, rhs: Contribution) -> Bool {
		return lhs.id == rhs.id
	}

	public func hash(into hasher: inout Hasher) {
		hasher.combine(self.id)
	}
}
