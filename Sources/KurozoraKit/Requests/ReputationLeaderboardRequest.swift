//
//  ReputationLeaderboardRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 15/12/2026.
//  MIT License
//

import Foundation

/// A request that fetches the users ranked by reputation.
public struct ReputationLeaderboardRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private var _cursor: PageCursor?
	private var _limit: Int

	// MARK: - Initializers
	internal init(context: RequestContext) {
		self.context = context
		self._cursor = nil
		self._limit = 25
	}

	// MARK: - Modifiers
	/// Sets the pagination cursor for fetching the next page.
	public func cursor(_ cursor: PageCursor?) -> Self {
		var copy = self
		copy._cursor = cursor
		return copy
	}

	/// Sets the maximum number of items to return per page.
	public func limit(_ limit: Int) -> Self {
		var copy = self
		copy._limit = limit
		return copy
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<UserIdentity> {
		let path = self._cursor?.urlString ?? KKEndpoint.Leaderboards.reputation.endpointValue
		let request = KKRequest<ResourceCollection<UserIdentity>>(
			path: path,
			method: .get,
			headers: self.context.headers,
			query: ["limit": self._limit]
		)
		return try await self.context.client.send(request)
	}
}
