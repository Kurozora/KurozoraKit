//
//  UpdateLibraryEmbedRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 09/12/2026.
//  MIT License
//

import Foundation

/// A request that updates the options of a library embed.
public struct UpdateLibraryEmbedRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let libraryEmbedID: String
	private var _kind: LibraryKind?
	private var _status: LibraryStatus?
	private var _sortType: LibrarySortType?
	private var _sortOption: LibrarySortOption?
	private var _titleCount: Int?
	private var _layout: LibraryEmbedLayout?
	private var _cellStyle: Int?
	private var _imageColumnCount: Int?
	private var _appearance: LibraryEmbedAppearance?
	private var _lightTheme: String?
	private var _darkTheme: String?
	private var _showsHeader: Bool?
	private var _showsFullTitles: Bool?
	private var _showsProgress: Bool?
	private var _showsRating: Bool?
	private var _hasAutomaticHeight: Bool?
	private var _hasTransparentBackground: Bool?
	private var _websites: [String]?

	// MARK: - Initializers
	internal init(context: RequestContext, libraryEmbedID: String) {
		self.context = context
		self.libraryEmbedID = libraryEmbedID
	}

	// MARK: - Modifiers
	/// Sets the kind of library the embed shows.
	public func kind(_ kind: LibraryKind) -> Self {
		var copy = self
		copy._kind = kind
		return copy
	}

	/// Sets the library status the embed shows.
	public func status(_ status: LibraryStatus) -> Self {
		var copy = self
		copy._status = status
		return copy
	}

	/// Sets the sort type and option of the embed's titles.
	public func sort(_ sortType: LibrarySortType, option sortOption: LibrarySortOption) -> Self {
		var copy = self
		copy._sortType = sortType
		copy._sortOption = sortOption
		return copy
	}

	/// Sets the number of titles the embed shows.
	public func titleCount(_ titleCount: Int) -> Self {
		var copy = self
		copy._titleCount = titleCount
		return copy
	}

	/// Sets the layout of the embed's titles.
	public func layout(_ layout: LibraryEmbedLayout) -> Self {
		var copy = self
		copy._layout = layout
		return copy
	}

	/// Sets the raw value of the library cell style the embed uses.
	public func cellStyle(_ cellStyle: Int) -> Self {
		var copy = self
		copy._cellStyle = cellStyle
		return copy
	}

	/// Sets the number of columns of the image in the grid layout, or zero for automatic.
	public func imageColumnCount(_ imageColumnCount: Int) -> Self {
		var copy = self
		copy._imageColumnCount = imageColumnCount
		return copy
	}

	/// Sets the appearance of the embed.
	public func appearance(_ appearance: LibraryEmbedAppearance) -> Self {
		var copy = self
		copy._appearance = appearance
		return copy
	}

	/// Sets the identifier of the theme the embed uses in light appearance.
	public func lightTheme(_ themeID: String) -> Self {
		var copy = self
		copy._lightTheme = themeID
		return copy
	}

	/// Sets the identifier of the theme the embed uses in dark appearance.
	public func darkTheme(_ themeID: String) -> Self {
		var copy = self
		copy._darkTheme = themeID
		return copy
	}

	/// Sets whether the embed shows its header.
	public func showsHeader(_ showsHeader: Bool) -> Self {
		var copy = self
		copy._showsHeader = showsHeader
		return copy
	}

	/// Sets whether the embed shows titles in full.
	public func showsFullTitles(_ showsFullTitles: Bool) -> Self {
		var copy = self
		copy._showsFullTitles = showsFullTitles
		return copy
	}

	/// Sets whether the embed shows the user's progress.
	public func showsProgress(_ showsProgress: Bool) -> Self {
		var copy = self
		copy._showsProgress = showsProgress
		return copy
	}

	/// Sets whether the embed shows the user's rating.
	public func showsRating(_ showsRating: Bool) -> Self {
		var copy = self
		copy._showsRating = showsRating
		return copy
	}

	/// Sets whether the embed's code grows the embed to fit every title.
	public func hasAutomaticHeight(_ hasAutomaticHeight: Bool) -> Self {
		var copy = self
		copy._hasAutomaticHeight = hasAutomaticHeight
		return copy
	}

	/// Sets whether the embed has a transparent background.
	public func hasTransparentBackground(_ hasTransparentBackground: Bool) -> Self {
		var copy = self
		copy._hasTransparentBackground = hasTransparentBackground
		return copy
	}

	/// Sets the websites that can show the embed.
	public func websites(_ websites: [String]) -> Self {
		var copy = self
		copy._websites = websites
		return copy
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<LibraryEmbed> {
		var body: [String: Any] = [:]

		if let kind = self._kind {
			body["kind"] = kind.rawValue
		}
		if let status = self._status {
			body["status"] = status.rawValue
		}
		if let sortType = self._sortType, let sortOption = self._sortOption {
			body["sort_type"] = sortType.rawValue
			body["sort_option"] = sortOption.rawValue
		}
		if let titleCount = self._titleCount {
			body["title_count"] = titleCount
		}
		if let layout = self._layout {
			body["layout"] = layout.rawValue
		}
		if let cellStyle = self._cellStyle {
			body["cell_style"] = cellStyle
		}
		if let imageColumnCount = self._imageColumnCount {
			body["image_column_count"] = imageColumnCount
		}
		if let appearance = self._appearance {
			body["appearance"] = appearance.rawValue
		}
		if let lightTheme = self._lightTheme {
			body["light_theme"] = lightTheme
		}
		if let darkTheme = self._darkTheme {
			body["dark_theme"] = darkTheme
		}
		if let showsHeader = self._showsHeader {
			body["shows_header"] = showsHeader
		}
		if let showsFullTitles = self._showsFullTitles {
			body["shows_full_titles"] = showsFullTitles
		}
		if let showsProgress = self._showsProgress {
			body["shows_progress"] = showsProgress
		}
		if let showsRating = self._showsRating {
			body["shows_rating"] = showsRating
		}
		if let hasAutomaticHeight = self._hasAutomaticHeight {
			body["has_automatic_height"] = hasAutomaticHeight
		}
		if let hasTransparentBackground = self._hasTransparentBackground {
			body["has_transparent_background"] = hasTransparentBackground
		}
		if let websites = self._websites {
			body["websites"] = websites.isEmpty ? "" : websites
		}

		let request = KKRequest<ResourceCollection<LibraryEmbed>>(
			path: KKEndpoint.Me.LibraryEmbeds.update(self.libraryEmbedID).endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(body)
		)
		return try await self.context.client.send(request)
	}
}
