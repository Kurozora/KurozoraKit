//
//  CastRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 07/12/2026.
//  MIT License
//

import Foundation

/// A request that fetches the cast of a show, game, or episode.
public struct CastRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let endpoint: String
	private var _cursor: PageCursor?
	private var _limit: Int
	private var _language: Language?

	// MARK: - Initializers
	internal init(context: RequestContext, endpoint: String) {
		self.context = context
		self.endpoint = endpoint
		self._cursor = nil
		self._limit = 25
		self._language = nil
	}

	// MARK: - Modifiers
	/// Sets the pagination cursor for fetching the next page.
	public func cursor(_ cursor: PageCursor?) -> Self {
		var copy = self
		copy._cursor = cursor
		return copy
	}

	/// Sets the maximum number of items to return per page.
	public func limit(_ limit: Int) -> Self {
		var copy = self
		copy._limit = limit
		return copy
	}

	/// Sets the language the cast is voiced in.
	public func language(_ language: Language?) -> Self {
		var copy = self
		copy._language = language
		return copy
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<CastIdentity> {
		var parameters: [String: Any] = [
			"limit": self._limit
		]

		if let language = self._language {
			parameters["language"] = language.code
		}

		let request = KKRequest<ResourceCollection<CastIdentity>>(
			path: self._cursor?.urlString ?? self.endpoint,
			method: .get,
			headers: self.context.headers,
			query: parameters
		)
		return try await self.context.client.send(request)
	}
}
