//
//  AddLibraryEmbedRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 09/12/2026.
//  MIT License
//

import Foundation

/// A request that adds a library embed to the authenticated user.
public struct AddLibraryEmbedRequest: Sendable {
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
			method: .post,
			headers: self.context.headers
		)
		return try await self.context.client.send(request)
	}
}
