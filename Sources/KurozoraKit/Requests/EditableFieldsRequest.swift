//
//  EditableFieldsRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that fetches the fields people can edit on an entry, or fill in on a new one.
public struct EditableFieldsRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let path: String
	private var _field: String?
	private var _page: Int?

	// MARK: - Initializers
	internal init(context: RequestContext, path: String) {
		self.context = context
		self.path = path
	}

	// MARK: - Modifiers
	/// Limits the response to the page of a row list field.
	public func rows(of field: String, page: Int) -> Self {
		var copy = self
		copy._field = field
		copy._page = page
		return copy
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<EditableField> {
		var query: [String: Any] = [:]

		if let field = self._field, let page = self._page {
			query["field"] = field
			query["page"] = page
		}

		let request = KKRequest<ResourceCollection<EditableField>>(
			path: self.path,
			method: .get,
			headers: self.context.headers,
			query: query.isEmpty ? nil : query
		)
		return try await self.context.client.send(request)
	}
}
