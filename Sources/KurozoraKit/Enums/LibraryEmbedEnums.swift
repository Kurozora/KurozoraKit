//
//  LibraryEmbedEnums.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 09/12/2026.
//  MIT License
//

import Foundation

/// The set of available library embed layouts.
public enum LibraryEmbedLayout: Int, CaseIterable, Codable, Sendable {
	// MARK: - Cases
	/// The titles sit in a row that scrolls sideways.
	case row = 0

	/// The titles sit in a column.
	case vertical = 1

	/// The titles sit in a grid.
	case grid = 2
}

/// The set of available library embed appearances.
public enum LibraryEmbedAppearance: Int, CaseIterable, Codable, Sendable {
	// MARK: - Cases
	/// The embed always uses the default Kurozora theme.
	case `default` = 3

	/// The embed follows the appearance of the visitor's device.
	case automatic = 0

	/// The embed always uses its light theme.
	case light = 1

	/// The embed always uses its dark theme.
	case dark = 2
}
