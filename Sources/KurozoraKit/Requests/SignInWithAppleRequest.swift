//
//  SignInWithAppleRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 26/04/2026.
//  MIT License
//

import Foundation
#if canImport(UIKit)
import UIKit
#endif

/// A request that signs in or registers an account using Sign in with Apple.
public struct SignInWithAppleRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let token: String

	// MARK: - Initializers
	internal init(context: RequestContext, token: String) {
		self.context = context
		self.token = token
	}

	// MARK: - Execution
	/// Performs the request.
	///
	/// - Returns: A ``SignInWithAppleResult`` describing the outcome of the attempt.
	/// - Throws: An ``APIError`` if the request fails or the response cannot be interpreted.
	@MainActor
	public func response() async throws -> SignInWithAppleResult {
		#if !canImport(UIKit) || os(watchOS)
		let parameters: [String: Any] = [
			"token": self.token,
			"client_supports_2fa": 1
		]
		#else
		let parameters: [String: Any] = [
			"token": self.token,
			"client_supports_2fa": 1,
			"platform": UIDevice.commonSystemName,
			"platform_version": UIDevice.current.systemVersion,
			"device_vendor": "Apple",
			"device_model": UIDevice.modelName
		]
		#endif

		let request = KKRequest<SignInAttemptResponse>(
			path: KKEndpoint.Users.siwaSignIn.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(parameters)
		)
		let response = try await self.context.client.send(request)

		if response.twoFactor == true, let challengeToken = response.challengeToken {
			return .requiresTwoFactor(challengeToken: challengeToken)
		}

		if let token = response.authenticationToken {
			self.context.applySignIn(token: token, user: response.data?.first)
			return .signedIn(OAuthResponse(data: response.data, authenticationToken: token, action: response.action))
		}

		throw APIError(
			message: "The service returned an unexpected sign-in response.",
			response: nil,
			request: nil
		)
	}
}
