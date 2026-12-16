//
//  MergePlanRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that fetches what merging an entry into another would do.
public struct MergePlanRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let kind: ContributionEntryKind
	private let entryID: String
	private let keeperID: String

	// MARK: - Initializers
	internal init(context: RequestContext, kind: ContributionEntryKind, entryID: String, keeperID: String) {
		self.context = context
		self.kind = kind
		self.entryID = entryID
		self.keeperID = keeperID
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> MergePlanResponse {
		let request = KKRequest<MergePlanResponse>(
			path: KKEndpoint.Contributions.mergePlan(self.kind, self.entryID).endpointValue,
			method: .get,
			headers: self.context.headers,
			query: ["keeper_id": self.keeperID]
		)
		return try await self.context.client.send(request)
	}
}
