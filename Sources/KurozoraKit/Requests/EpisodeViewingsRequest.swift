//
//  EpisodeViewingsRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

import Foundation

/// A request that fetches the authenticated user's episode viewings.
public struct EpisodeViewingsRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let episodeIDs: [KurozoraItemID]
	private var _cursor: PageCursor?
	private var _limit: Int
	private var _datePrecision: ViewingDatePrecision?

	// MARK: - Initializers
	internal init(context: RequestContext, episodeIDs: [KurozoraItemID]) {
		self.context = context
		self.episodeIDs = episodeIDs
		self._cursor = nil
		self._limit = 25
		self._datePrecision = nil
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

	/// Limits the viewings to those with the given date precision.
	public func datePrecision(_ datePrecision: ViewingDatePrecision?) -> Self {
		var copy = self
		copy._datePrecision = datePrecision
		return copy
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<EpisodeViewing> {
		var parameters: [String: Any] = ["limit": self._limit]
		if !self.episodeIDs.isEmpty {
			parameters["model_ids"] = self.episodeIDs.map { $0.rawValue }.joined(separator: ",")
		}
		if let datePrecision = self._datePrecision {
			parameters["date_precision"] = datePrecision.rawValue
		}

		let request = KKRequest<ResourceCollection<EpisodeViewing>>(
			path: self._cursor?.urlString ?? KKEndpoint.Me.Episodes.viewings.endpointValue,
			method: .get,
			headers: self.context.headers,
			query: parameters
		)
		return try await self.context.client.send(request)
	}
}
