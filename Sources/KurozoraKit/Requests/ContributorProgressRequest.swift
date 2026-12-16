//
//  ContributorProgressRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that fetches where the signed in user stands in the contributor tiers.
public struct ContributorProgressRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext

	// MARK: - Initializers
	internal init(context: RequestContext) {
		self.context = context
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ContributorProgressResponse {
		let request = KKRequest<ContributorProgressResponse>(
			path: KKEndpoint.Contributions.contributorProgress.endpointValue,
			method: .get,
			headers: self.context.headers
		)
		return try await self.context.client.send(request)
	}
}
