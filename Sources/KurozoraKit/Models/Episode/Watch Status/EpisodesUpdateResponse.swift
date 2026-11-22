//
//  EpisodesUpdateResponse.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

import Foundation

/// A root object that stores information about the update of several episodes.
public struct EpisodesUpdateResponse: Codable, Sendable {
	// MARK: - Properties
	/// The data included in the response for an episodes update request.
	public let data: EpisodesUpdateData
}

/// The data envelope returned by the episodes watch status endpoint.
public struct EpisodesUpdateData: Codable, Sendable {
	// MARK: - Properties
	/// The watch status the episodes were given.
	public let attributes: EpisodeUpdate

	/// The relationships of the update.
	public let relationships: EpisodesUpdateRelationships
}

/// The relationships envelope of an episodes update response.
public struct EpisodesUpdateRelationships: Codable, Sendable {
	// MARK: - Properties
	/// The episodes touched by the update.
	public let episodes: ResourceCollection<EpisodeIdentity>
}
