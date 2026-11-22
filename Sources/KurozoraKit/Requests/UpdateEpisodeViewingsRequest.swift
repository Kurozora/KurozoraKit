//
//  UpdateEpisodeViewingsRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

import Foundation

/// A request that changes the date of one or more episode viewings.
public struct UpdateEpisodeViewingsRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let viewingIDs: [KurozoraItemID]
	private let datePrecision: ViewingDatePrecision
	private var _watchedAt: Date?

	// MARK: - Initializers
	internal init(context: RequestContext, viewingIDs: [KurozoraItemID], datePrecision: ViewingDatePrecision) {
		self.context = context
		self.viewingIDs = viewingIDs
		self.datePrecision = datePrecision
		self._watchedAt = nil
	}

	// MARK: - Modifiers
	/// Sets the date the episodes were watched.
	public func watchedAt(_ watchedAt: Date?) -> Self {
		var copy = self
		copy._watchedAt = watchedAt
		return copy
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<EpisodeViewing> {
		var parameters: [String: Any] = [
			"ids": self.viewingIDs.map { $0.rawValue },
			"date_precision": self.datePrecision.rawValue,
		]
		if let watchedAt = self._watchedAt {
			parameters["watched_at"] = Int(watchedAt.timeIntervalSince1970)
		}

		let request = KKRequest<ResourceCollection<EpisodeViewing>>(
			path: KKEndpoint.Me.Episodes.updateViewings.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(parameters)
		)
		return try await self.context.client.send(request)
	}
}
