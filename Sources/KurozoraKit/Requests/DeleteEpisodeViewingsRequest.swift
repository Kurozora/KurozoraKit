//
//  DeleteEpisodeViewingsRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

import Foundation

/// A request that removes one or more episode viewings.
public struct DeleteEpisodeViewingsRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let viewingIDs: [KurozoraItemID]

	// MARK: - Initializers
	internal init(context: RequestContext, viewingIDs: [KurozoraItemID]) {
		self.context = context
		self.viewingIDs = viewingIDs
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<EpisodeViewing> {
		let parameters: [String: Any] = [
			"ids": self.viewingIDs.map { $0.rawValue },
		]

		let request = KKRequest<ResourceCollection<EpisodeViewing>>(
			path: KKEndpoint.Me.Episodes.deleteViewings.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(parameters)
		)
		return try await self.context.client.send(request)
	}
}
