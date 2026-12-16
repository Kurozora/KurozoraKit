//
//  FieldLock.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A lock that keeps a field of an entry from changing.
public struct FieldLock: Codable, Sendable {
	// MARK: - Properties
	/// The identifier of the lock.
	public let id: String

	/// The type of the resource.
	public let type: String

	/// The relative link to the resource.
	public let href: String

	/// The attributes of the lock.
	public let attributes: FieldLock.Attributes

	/// The relationships of the lock.
	public let relationships: FieldLock.Relationships?
}

// MARK: - Attributes
extension FieldLock {
	/// The attributes of a lock.
	public struct Attributes: Codable, Sendable {
		// MARK: - Properties
		/// The key of the locked field.
		public let field: String?

		/// The name of the locked field.
		public let name: String

		/// Whether importers can't change the field.
		public let blocksImporters: Bool

		/// Whether contributors can't change the field.
		public let blocksContributors: Bool

		/// The reason for the lock.
		public let reason: String?

		/// Whether a change made the lock.
		public let isAutomatic: Bool

		/// The values importers found while the field was locked.
		public let upstreamValues: [FieldLock.UpstreamValue]

		/// The date the lock was made.
		public let createdAt: Date?

		/// The date the lock was released.
		public let releasedAt: Date?
	}

	/// A value an importer found for a locked field.
	public struct UpstreamValue: Codable, Sendable {
		// MARK: - Properties
		/// The name of the importer.
		public let importer: String

		/// The key of the field.
		public let field: String

		/// The name of the field.
		public let name: String

		/// The value the importer found.
		public let value: String?
	}

	/// The relationships of a lock.
	public struct Relationships: Codable, Sendable {
		// MARK: - Properties
		/// The person who made the lock.
		public let users: ResourceCollection<User>?
	}
}
