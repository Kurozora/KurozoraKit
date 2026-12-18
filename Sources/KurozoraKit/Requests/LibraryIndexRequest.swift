//
//  LibraryIndexRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 07/12/2026.
//  MIT License
//

import Foundation

/// A request that fetches the complete index of a user's library for one kind.
public struct LibraryIndexRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let userIdentity: UserIdentity
	private let kind: LibraryKind

	// MARK: - Initializers
	internal init(context: RequestContext, userIdentity: UserIdentity, kind: LibraryKind) {
		self.context = context
		self.userIdentity = userIdentity
		self.kind = kind
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> LibraryIndexResponse {
		return try await self.context.client.send(self.makeRequest())
	}

	/// Executes the request with an `If-None-Match` validator.
	///
	/// - Parameter etag: The entity tag from the previous response.
	///
	/// - Returns: The conditional outcome of the request.
	public func response(ifNoneMatch etag: String?) async throws -> KKConditionalResponse<LibraryIndexResponse> {
		return try await self.context.client.send(self.makeRequest(), ifNoneMatch: etag)
	}

	private func makeRequest() -> KKRequest<LibraryIndexResponse> {
		let query: [String: Any] = [
			"kind": self.kind.rawValue,
		]

		return KKRequest<LibraryIndexResponse>(
			path: KKEndpoint.Users.libraryIndex(self.userIdentity).endpointValue,
			method: .get,
			headers: self.context.headers,
			query: query
		)
	}
}
