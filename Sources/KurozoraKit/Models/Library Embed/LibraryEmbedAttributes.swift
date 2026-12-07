//
//  LibraryEmbedAttributes.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 09/12/2026.
//  MIT License
//

import Foundation

extension LibraryEmbed {
	/// A root object that stores information about a single library embed.
	public struct Attributes: Codable, Sendable {
		// MARK: - Properties
		/// The kind of library the embed shows.
		public let kind: LibraryKind

		/// The library status the embed shows.
		public let status: LibraryStatus

		/// The sort type of the embed's titles.
		public let sortType: LibrarySortType

		/// The sort option of the embed's titles.
		public let sortOption: LibrarySortOption

		/// The number of titles the embed shows.
		public let titleCount: Int

		/// The layout of the embed's titles.
		public let layout: LibraryEmbedLayout

		/// The raw value of the library cell style the embed uses.
		public let cellStyle: Int

		/// The number of columns of the image in the grid layout, or zero for automatic.
		public let imageColumnCount: Int

		/// The appearance of the embed.
		public let appearance: LibraryEmbedAppearance

		/// The theme the embed uses in light appearance.
		public let lightTheme: LibraryEmbed.Theme

		/// The theme the embed uses in dark appearance.
		public let darkTheme: LibraryEmbed.Theme

		/// Whether the embed shows its header.
		public let showsHeader: Bool

		/// Whether the embed shows titles in full.
		public let showsFullTitles: Bool

		/// Whether the embed shows the user's progress.
		public let showsProgress: Bool

		/// Whether the embed shows the user's rating.
		public let showsRating: Bool

		/// Whether the embed's code grows the embed to fit every title.
		public let hasAutomaticHeight: Bool

		/// Whether the embed has a transparent background.
		public let hasTransparentBackground: Bool

		/// The websites that can show the embed.
		public let websites: [String]

		/// The height the embed's code gives it.
		public let height: Int

		/// The version of the embed's rendering options.
		public let version: String

		/// The link to the embed.
		public let embedURL: String

		/// The code that shows the embed on a website.
		public let embedCode: String

		/// The link to the embed's titles as JSON.
		public let jsonURL: String

		/// The link to the embed's image.
		public let imageURL: String

		/// The link to the library list on the user's profile.
		public let libraryURL: String

		/// The title of the library the embed shows.
		public let libraryTitle: String
	}
}
