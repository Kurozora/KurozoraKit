//
//  AddPasskeyRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that adds a passkey to the authenticated user.
public struct AddPasskeyRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let name: String
	private let credential: String

	// MARK: - Initializers
	internal init(context: RequestContext, name: String, credential: String) {
		self.context = context
		self.name = name
		self.credential = credential
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> PasskeyResponse {
		let request = KKRequest<PasskeyResponse>(
			path: KKEndpoint.Me.passkeys.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded([
				"name": self.name,
				"credential": self.credential
			])
		)
		return try await self.context.client.send(request)
	}
}
