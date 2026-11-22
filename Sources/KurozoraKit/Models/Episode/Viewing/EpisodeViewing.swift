//
//  EpisodeViewing.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

import Foundation

/// A root object that stores information about a viewing of an episode.
public struct EpisodeViewing: KurozoraItem, Codable, Hashable {
	// MARK: - Properties
	public let id: KurozoraItemID

	/// The type of the resource.
	public let type: String

	/// The attributes belonging to the viewing.
	public let attributes: EpisodeViewing.Attributes

	/// The relationships belonging to the viewing.
	public let relationships: EpisodeViewing.Relationships

	// MARK: - Functions
	public static func == (lhs: EpisodeViewing, rhs: EpisodeViewing) -> Bool {
		return lhs.id == rhs.id
	}

	public func hash(into hasher: inout Hasher) {
		hasher.combine(self.id)
	}
}
