//
//  EditableRowRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that returns the text of a drafted row of an entry's row list.
public struct EditableRowRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let kind: ContributionEntryKind
	private let entryID: String
	private let field: String
	private let row: [String: ContributionValue]

	// MARK: - Initializers
	internal init(context: RequestContext, kind: ContributionEntryKind, entryID: String, field: String, row: [String: ContributionValue]) {
		self.context = context
		self.kind = kind
		self.entryID = entryID
		self.field = field
		self.row = row
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> EditableRowResponse {
		let row: [String: Any] = self.row.reduce(into: [:]) { row, column in
			switch column.value {
			case .bool(let bool):
				row[column.key] = bool
			default:
				if let text = column.value.stringValue {
					row[column.key] = text
				}
			}
		}

		let request = KKRequest<EditableRowResponse>(
			path: KKEndpoint.Contributions.editRow(self.kind, self.entryID).endpointValue,
			method: .get,
			headers: self.context.headers,
			query: [
				"field": self.field,
				"row": row
			]
		)
		return try await self.context.client.send(request)
	}
}
