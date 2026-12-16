//
//  EditableMatch.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A record a field of an entry can pick.
public struct EditableMatch: Codable, Sendable, Hashable {
	// MARK: - Properties
	/// The value the record fills in.
	public let value: ContributionValue

	/// The name of the record.
	public let name: String

	/// The line under the record's name.
	public let detail: String?

	/// The link to the record's picture.
	public let imageURL: String?
}
