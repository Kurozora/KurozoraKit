//
//  LibraryEmbedsRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 09/12/2026.
//  MIT License
//

import Foundation

/// A request that fetches the authenticated user's library embeds.
public struct LibraryEmbedsRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext

	// MARK: - Initializers
	internal init(context: RequestContext) {
		self.context = context
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<LibraryEmbed> {
		let request = KKRequest<ResourceCollection<LibraryEmbed>>(
			path: KKEndpoint.Me.LibraryEmbeds.index.endpointValue,
			method: .get,
			headers: self.context.headers
		)
		return try await self.context.client.send(request)
	}
}
