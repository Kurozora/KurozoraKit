//
//  UpdateChildAccountRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 10/12/2026.
//  MIT License
//

import Foundation

/// A request that updates the preferences of a child account in the authenticated user's family.
public struct UpdateChildAccountRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let userIdentity: UserIdentity
	private var _preferredLanguage: String?
	private var _preferredTVRating: Int?
	private var _preferredTimezone: String?
	private var _ratingStyle: RatingStyle?

	// MARK: - Initializers
	internal init(context: RequestContext, userIdentity: UserIdentity) {
		self.context = context
		self.userIdentity = userIdentity
		self._preferredLanguage = nil
		self._preferredTVRating = nil
		self._preferredTimezone = nil
		self._ratingStyle = nil
	}

	// MARK: - Modifiers
	/// Sets the code of the language the child account uses.
	public func preferredLanguage(_ languageCode: String) -> Self {
		var copy = self
		copy._preferredLanguage = languageCode
		return copy
	}

	/// Sets the highest TV rating the child account sees.
	public func preferredTVRating(_ tvRating: Int) -> Self {
		var copy = self
		copy._preferredTVRating = tvRating
		return copy
	}

	/// Sets the time zone the child account uses.
	public func preferredTimezone(_ timezone: String) -> Self {
		var copy = self
		copy._preferredTimezone = timezone
		return copy
	}

	/// Sets the style the child account uses to rate and review media.
	public func ratingStyle(_ ratingStyle: RatingStyle) -> Self {
		var copy = self
		copy._ratingStyle = ratingStyle
		return copy
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<User> {
		var body: [String: Any] = [:]

		if let preferredLanguage = self._preferredLanguage {
			body["preferredLanguage"] = preferredLanguage
		}
		if let preferredTVRating = self._preferredTVRating {
			body["preferredTVRating"] = preferredTVRating
		}
		if let preferredTimezone = self._preferredTimezone {
			body["preferredTimezone"] = preferredTimezone
		}
		if let ratingStyle = self._ratingStyle {
			body["ratingStyle"] = ratingStyle.rawValue
		}

		let request = KKRequest<ResourceCollection<User>>(
			path: KKEndpoint.Me.Family.update(self.userIdentity).endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(body)
		)
		return try await self.context.client.send(request)
	}
}
