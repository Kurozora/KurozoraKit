//
//  EpisodeViewingRelationships.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

import Foundation

extension EpisodeViewing {
	/// The relationships of an episode viewing.
	public struct Relationships: Codable, Sendable {
		// MARK: - Properties
		/// The episodes belonging to the viewing.
		public let episodes: ResourceCollection<EpisodeIdentity>
	}
}
