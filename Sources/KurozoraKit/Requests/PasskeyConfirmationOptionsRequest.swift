//
//  PasskeyConfirmationOptionsRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that fetches the options for confirming it's the authenticated user with a passkey.
public struct PasskeyConfirmationOptionsRequest: Sendable {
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
			path: KKEndpoint.Me.passkeyConfirmationOptions.endpointValue,
			method: .get,
			headers: self.context.headers
		)
		return try await self.context.client.send(request)
	}
}
