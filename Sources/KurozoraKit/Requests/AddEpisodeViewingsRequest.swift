//
//  AddEpisodeViewingsRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

import Foundation

/// A request that adds viewings to one or more episodes.
public struct AddEpisodeViewingsRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let episodeIDs: [KurozoraItemID]
	private let datePrecision: ViewingDatePrecision
	private var _watchedAt: Date?
	private var _times: Int

	// MARK: - Initializers
	internal init(context: RequestContext, episodeIDs: [KurozoraItemID], datePrecision: ViewingDatePrecision) {
		self.context = context
		self.episodeIDs = episodeIDs
		self.datePrecision = datePrecision
		self._watchedAt = nil
		self._times = 1
	}

	// MARK: - Modifiers
	/// Sets the date the episodes were watched.
	public func watchedAt(_ watchedAt: Date?) -> Self {
		var copy = self
		copy._watchedAt = watchedAt
		return copy
	}

	/// Sets the number of viewings added to each episode.
	public func times(_ times: Int) -> Self {
		var copy = self
		copy._times = times
		return copy
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<EpisodeViewing> {
		var parameters: [String: Any] = [
			"model_ids": self.episodeIDs.map { $0.rawValue },
			"date_precision": self.datePrecision.rawValue,
			"times": self._times,
		]
		if let watchedAt = self._watchedAt {
			parameters["watched_at"] = Int(watchedAt.timeIntervalSince1970)
		}

		let request = KKRequest<ResourceCollection<EpisodeViewing>>(
			path: KKEndpoint.Me.Episodes.viewings.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(parameters)
		)
		return try await self.context.client.send(request)
	}
}
