//
//  MergePlan.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// What merging an entry into another would do.
public struct MergePlan: Codable, Sendable {
	// MARK: - Properties
	/// The reasons the merge can't happen.
	public let blockers: [String]

	/// What the merge moves, as people read it.
	public let lines: [String]?
}

/// A root object that stores a merge plan.
public struct MergePlanResponse: Codable, Sendable {
	// MARK: - Properties
	/// The merge plan.
	public let data: MergePlan
}
