//
//  RefreshSource.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 17/12/2026.
//  MIT License
//

import Foundation

/// A source an entry can be refreshed from.
public struct RefreshSource: Codable, Hashable, Sendable {
	// MARK: - Properties
	/// The key of the source.
	public let key: String

	/// The name of the source.
	public let name: String

	/// What the source refreshes.
	public let detail: String

	/// Why the source can't run yet.
	public let missing: String?
}
