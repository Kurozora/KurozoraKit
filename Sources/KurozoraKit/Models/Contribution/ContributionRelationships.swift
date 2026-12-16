//
//  ContributionRelationships.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

extension Contribution {
	/// A root object that stores information about contribution relationships.
	public struct Relationships: Codable, Sendable {
		// MARK: - Properties
		/// The author of the contribution.
		public let users: ResourceCollection<User>?

		/// The show the contribution is about.
		public let shows: ResourceCollection<Show>?
	}
}
