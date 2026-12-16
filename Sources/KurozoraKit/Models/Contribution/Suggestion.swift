//
//  Suggestion.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A value an importer found that differs from a locked field.
public struct Suggestion: Codable, Sendable {
	// MARK: - Properties
	/// The identifier of the suggestion.
	public let id: String

	/// The type of the resource.
	public let type: String

	/// The relative link to the resource.
	public let href: String

	/// The attributes of the suggestion.
	public let attributes: Suggestion.Attributes
}

// MARK: - Attributes
extension Suggestion {
	/// The attributes of a suggestion.
	public struct Attributes: Codable, Sendable {
		// MARK: - Properties
		/// The key of the field.
		public let field: String

		/// The name of the field.
		public let name: String

		/// The value the entry holds now.
		public let currentValue: String?

		/// The value the importer found.
		public let suggestedValue: String?

		/// The name of the importer.
		public let importer: String

		/// The name of the entry.
		public let entryName: String?

		/// The date the importer found the value.
		public let createdAt: Date
	}
}
