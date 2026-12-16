//
//  EpisodeRenumbering.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// An episode whose numbers a renumbering changes.
public struct EpisodeRenumbering: Codable, Sendable {
	// MARK: - Properties
	/// The identifier of the episode.
	public let episodeID: String

	/// The title of the episode.
	public let title: String?

	/// The number of the episode in its season before the renumbering.
	public let oldNumber: Int?

	/// The number of the episode in its season after the renumbering.
	public let newNumber: Int?

	/// The overall number of the episode before the renumbering.
	public let oldNumberTotal: Int?

	/// The overall number of the episode after the renumbering.
	public let newNumberTotal: Int?
}

/// A root object that stores the episodes a renumbering changes.
public struct EpisodeRenumberingResponse: Codable, Sendable {
	// MARK: - Properties
	/// The episodes the renumbering changes.
	public let data: [EpisodeRenumbering]
}
