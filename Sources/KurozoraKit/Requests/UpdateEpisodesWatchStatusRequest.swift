//
//  UpdateEpisodesWatchStatusRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

import Foundation

/// A request that updates the watch status of one or more episodes.
public struct UpdateEpisodesWatchStatusRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let episodeIDs: [KurozoraItemID]
	private let isWatched: Bool

	// MARK: - Initializers
	internal init(context: RequestContext, episodeIDs: [KurozoraItemID], isWatched: Bool) {
		self.context = context
		self.episodeIDs = episodeIDs
		self.isWatched = isWatched
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> EpisodesUpdateResponse {
		precondition(!self.episodeIDs.isEmpty, "UpdateEpisodesWatchStatusRequest requires at least one episodeID.")

		let chunks = self.episodeIDs.chunked(by: 500)
		var iterator = chunks.makeIterator()

		guard let firstChunk = iterator.next() else {
			fatalError("Unreachable, episodeIDs is non-empty.")
		}

		var lastResponse = try await self.send(chunk: firstChunk)
		while let chunk = iterator.next() {
			lastResponse = try await self.send(chunk: chunk)
		}
		return lastResponse
	}

	private func send(chunk: [KurozoraItemID]) async throws -> EpisodesUpdateResponse {
		let parameters: [String: Any] = [
			"model_ids": chunk.map { $0.rawValue },
			"is_watched": self.isWatched,
		]

		let request = KKRequest<EpisodesUpdateResponse>(
			path: KKEndpoint.Me.Episodes.watched.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(parameters)
		)
		return try await self.context.client.send(request)
	}
}
