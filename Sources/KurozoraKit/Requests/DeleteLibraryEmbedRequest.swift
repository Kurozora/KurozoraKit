//
//  DeleteLibraryEmbedRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 09/12/2026.
//  MIT License
//

import Foundation

/// A request that removes a library embed from the authenticated user.
public struct DeleteLibraryEmbedRequest: Sendable {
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
	public func response() async throws -> KKSuccess {
		let request = KKRequest<KKSuccess>(
			path: KKEndpoint.Me.LibraryEmbeds.delete(self.libraryEmbedID).endpointValue,
			method: .post,
			headers: self.context.headers
		)
		return try await self.context.client.send(request)
	}
}
