//
//  EditableRowResponse.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A root object that stores the text of a drafted row.
public struct EditableRowResponse: Codable, Sendable {
	// MARK: - Properties
	/// The drafted row as people see it.
	public let data: EditableField.Row
}
