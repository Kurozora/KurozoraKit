//
//  EpisodeToolFormRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that fetches the episode tools of a season with a tool's inputs and preview.
public struct EpisodeToolFormRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let seasonID: String
	private let tool: String
	private let options: [String: String]

	// MARK: - Initializers
	internal init(context: RequestContext, seasonID: String, tool: String, options: [String: String]) {
		self.context = context
		self.seasonID = seasonID
		self.tool = tool
		self.options = options
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> EpisodeToolFormResponse {
		let request = KKRequest<EpisodeToolFormResponse>(
			path: KKEndpoint.Contributions.episodeTools(self.seasonID).endpointValue,
			method: .get,
			headers: self.context.headers,
			query: [
				"tool": self.tool,
				"options": self.options
			]
		)
		return try await self.context.client.send(request)
	}
}
