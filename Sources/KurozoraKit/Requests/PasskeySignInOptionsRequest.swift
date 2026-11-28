//
//  PasskeySignInOptionsRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that fetches the options for signing in with a passkey.
public struct PasskeySignInOptionsRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext

	// MARK: - Initializers
	internal init(context: RequestContext) {
		self.context = context
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> PasskeyOptionsResponse {
		let request = KKRequest<PasskeyOptionsResponse>(
			path: KKEndpoint.Users.passkeySignInOptions.endpointValue,
			method: .get,
			headers: self.context.headers
		)
		return try await self.context.client.send(request)
	}
}
