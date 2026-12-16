//
//  ContributorProgress.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// Where the signed in user stands in the contributor tiers.
public struct ContributorProgress: Codable, Sendable {
	// MARK: - Properties
	/// The user's tier.
	public let tier: ContributorTier

	/// The number of the user's accepted changes.
	public let acceptedCount: Int

	/// What the user needs to reach the next tier.
	public let nextStep: String?

	/// How far the user is toward the next tier, from 0 to 1.
	public let progress: Double

	/// Every tier in order.
	public let tiers: [ContributorProgress.Tier]

	/// The link to the guide that explains contributing.
	public let guideURL: String
}

// MARK: - Tier
extension ContributorProgress {
	/// A contributor tier as people read it.
	public struct Tier: Codable, Sendable {
		// MARK: - Properties
		/// The tier.
		public let tier: ContributorTier

		/// The name of the tier.
		public let name: String

		/// What changes the tier lets people make.
		public let summary: String

		/// What the tier asks for.
		public let requirement: String?
	}
}

/// A root object that stores the signed in user's contributor progress.
public struct ContributorProgressResponse: Codable, Sendable {
	// MARK: - Properties
	/// The user's contributor progress.
	public let data: ContributorProgress
}
