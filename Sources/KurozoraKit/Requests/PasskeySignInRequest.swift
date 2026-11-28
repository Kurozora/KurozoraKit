//
//  PasskeySignInRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation
#if canImport(UIKit)
import UIKit
#endif

/// A request that signs a user in with a passkey.
public struct PasskeySignInRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let credential: String

	// MARK: - Initializers
	internal init(context: RequestContext, credential: String) {
		self.context = context
		self.credential = credential
	}

	// MARK: - Execution
	/// Performs the request.
	///
	/// - Returns: A ``SignInResult`` describing the outcome of the attempt.
	/// - Throws: An ``APIError`` if the request fails or the response cannot be interpreted.
	@MainActor
	public func response() async throws -> SignInResult {
		#if !canImport(UIKit) || os(watchOS)
		let parameters: [String: Any] = [
			"credential": self.credential
		]
		#else
		let parameters: [String: Any] = [
			"credential": self.credential,
			"platform": UIDevice.commonSystemName,
			"platform_version": UIDevice.current.systemVersion,
			"device_vendor": "Apple",
			"device_model": UIDevice.modelName
		]
		#endif

		let request = KKRequest<SignInAttemptResponse>(
			path: KKEndpoint.Users.passkeySignIn.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(parameters)
		)
		let response = try await self.context.client.send(request)

		if response.twoFactor == true, let challengeToken = response.challengeToken {
			return .requiresTwoFactor(challengeToken: challengeToken)
		}

		if let token = response.authenticationToken, let users = response.data {
			self.context.applySignIn(token: token, user: users.first)
			return .signedIn(SignInResponse(data: users, authenticationToken: token))
		}

		throw APIError(
			message: "The service returned an unexpected sign-in response.",
			response: nil,
			request: nil
		)
	}
}
