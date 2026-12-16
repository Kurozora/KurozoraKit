//
//  ContributionAttributes.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

extension Contribution {
	/// A root object that stores information about a single contribution.
	public struct Attributes: Codable, Sendable {
		// MARK: - Properties
		/// The kind of the contribution.
		public let kind: ContributionKind

		/// The status of the contribution.
		public let status: ContributionStatus

		/// The name of the importer that made the contribution.
		public let importer: String?

		/// The author's note about the contribution.
		public let note: String?

		/// The link to the source the contribution cites.
		public let sourceURL: String?

		/// The kind of source the contribution cites.
		public let sourceKind: ContributionSourceKind?

		/// The changes of the contribution.
		public let changes: [Contribution.Change]

		/// The date the contribution was made.
		public let createdAt: Date

		/// The date the contribution takes effect.
		public let takesEffectAt: Date?

		/// The identifier of the entry a merge keeps.
		public let mergedIntoID: String?

		/// The identifiers of the entries a removed entry duplicated.
		public let duplicateOfIDs: [String]?

		/// The author's record of reviewed changes.
		public let authorRecord: Contribution.AuthorRecord?

		/// The name of the entry the contribution is about.
		public let entryName: String?

		/// The kind of the entry the contribution is about.
		public let entryKind: ContributionEntryKind?

		/// The identifier of the entry the contribution is about.
		public let entryID: String?
	}
}

// MARK: - Change
extension Contribution {
	/// A change to one field of an entry.
	public struct Change: Codable, Sendable, Hashable {
		// MARK: - Properties
		/// The identifier of the change.
		public let id: String

		/// The key of the changed field.
		public let field: String

		/// The name of the changed field.
		public let name: String

		/// The value before the change.
		public let oldValue: String?

		/// The value after the change.
		public let newValue: String?

		/// The value the entry holds now.
		public let currentValue: String?

		/// The status of the change.
		public let status: ContributionChangeStatus

		/// The status of the change as people read it.
		public let statusName: String?

		/// The reviewer's note about the change.
		public let reviewNote: String?

		/// The date the change was reviewed.
		public let reviewedAt: Date?

		/// Whether a later change undid this one.
		public let isReverted: Bool

		/// The links to the images before the change.
		public let oldImageURLs: [String]?

		/// The links to the images after the change.
		public let newImageURLs: [String]?
	}
}

// MARK: - AuthorRecord
extension Contribution {
	/// The record of an author's reviewed changes.
	public struct AuthorRecord: Codable, Sendable, Hashable {
		// MARK: - Properties
		/// The author's contributor tier.
		public let tier: ContributorTier?

		/// The number of the author's changes that were accepted.
		public let acceptedCount: Int

		/// The number of the author's changes that were rejected or undone.
		public let rejectedOrRevertedCount: Int
	}
}
