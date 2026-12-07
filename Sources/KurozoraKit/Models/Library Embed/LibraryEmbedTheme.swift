//
//  LibraryEmbedTheme.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 09/12/2026.
//  MIT License
//

import Foundation

extension LibraryEmbed {
	/// A root object that stores information about the theme of a library embed.
	public struct Theme: Codable, Sendable {
		// MARK: - Properties
		/// The identifier of the theme.
		public let id: String

		/// The name of the theme.
		public let name: String

		/// The preview colors of the theme.
		public let colors: LibraryEmbed.Theme.Colors
	}
}

extension LibraryEmbed.Theme {
	/// A root object that stores the preview colors of a library embed theme.
	public struct Colors: Codable, Sendable {
		// MARK: - Properties
		/// The hex value of the background color.
		public let background: String

		/// The hex value of the cell color.
		public let cell: String

		/// The hex value of the tint color.
		public let tint: String
	}
}
