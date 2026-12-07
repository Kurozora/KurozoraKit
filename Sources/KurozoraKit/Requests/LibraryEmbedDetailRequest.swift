//
//  LibraryEmbedDetailRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 09/12/2026.
//  MIT License
//

import Foundation

/// A request that fetches the details of a library embed.
public struct LibraryEmbedDetailRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let libraryEmbedID: String

	// MARK: - Initializers
	internal init(context: RequestContext, libraryEmbedID: String) {
		self.context = context
		self.libraryEmbedID = libraryEmbedID
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<LibraryEmbed> {
		let request = KKRequest<ResourceCollection<LibraryEmbed>>(
			path: KKEndpoint.Me.LibraryEmbeds.details(self.libraryEmbedID).endpointValue,
			method: .get,
			headers: self.context.headers
		)
		return try await self.context.client.send(request)
	}
}
