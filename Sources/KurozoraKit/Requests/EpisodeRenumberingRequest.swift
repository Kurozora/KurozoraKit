//
//  EpisodeRenumberingRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that fetches what renumbering a season's episodes would change.
public struct EpisodeRenumberingRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let seasonID: String
	private let isAiredOrder: Bool
	private let isNumberingOverall: Bool

	// MARK: - Initializers
	internal init(context: RequestContext, seasonID: String, isAiredOrder: Bool, isNumberingOverall: Bool) {
		self.context = context
		self.seasonID = seasonID
		self.isAiredOrder = isAiredOrder
		self.isNumberingOverall = isNumberingOverall
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> EpisodeRenumberingResponse {
		let request = KKRequest<EpisodeRenumberingResponse>(
			path: KKEndpoint.Contributions.renumberEpisodes(self.seasonID).endpointValue,
			method: .get,
			headers: self.context.headers,
			query: [
				"order": self.isAiredOrder ? "aired" : "number",
				"number_overall": self.isNumberingOverall ? 1 : 0
			]
		)
		return try await self.context.client.send(request)
	}
}
