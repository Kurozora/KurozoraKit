//
//  EditableField.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A field of an entry people can edit.
public struct EditableField: Codable, Sendable, Hashable {
	// MARK: - Properties
	/// The key of the field.
	public let field: String

	/// The name of the field.
	public let name: String

	/// The text that explains the field.
	public let help: String?

	/// The value the entry holds.
	public let value: ContributionValue

	/// Whether a change to the field waits for review.
	public let waitsForReview: Bool

	/// The kind of input the field uses.
	public let kind: EditableField.Kind?

	/// The key of the section the field sits in.
	public let section: String?

	/// The name of the section the field sits in.
	public let sectionName: String?

	/// The key of the card the field sits in.
	public let card: String?

	/// The name of the card the field sits in.
	public let cardName: String?

	/// Whether the field needs a value.
	public let isRequired: Bool

	/// The choices of a menu field.
	public let choices: [EditableField.Choice]?

	/// The text shown before the value.
	public let prefix: String?

	/// What the field searches to pick its entries.
	public let source: String?

	/// The columns of a row list field.
	public let columns: [EditableField.Column]?

	/// The images of an image list field.
	public let images: [EditableImage]?

	/// The names of the entries a list or picker field holds.
	public let entries: [EditableField.Choice]?

	/// The descriptions of the rows of a row list field.
	public let rows: [EditableField.Row]?

	/// The number of rows a row list field holds.
	public let rowCount: Int?

	/// The largest size an image of the field is kept at.
	public let maximumImageSize: EditableField.ImageSize?

	// MARK: - Initializers
	public init(from decoder: Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)
		self.field = try container.decode(String.self, forKey: .field)
		self.name = try container.decode(String.self, forKey: .name)
		self.help = try container.decodeIfPresent(String.self, forKey: .help)
		self.value = try container.decodeIfPresent(ContributionValue.self, forKey: .value) ?? .null
		self.waitsForReview = try container.decodeIfPresent(Bool.self, forKey: .waitsForReview) ?? false
		self.kind = try container.decodeIfPresent(EditableField.Kind.self, forKey: .kind)
		self.section = try container.decodeIfPresent(String.self, forKey: .section)
		self.sectionName = try container.decodeIfPresent(String.self, forKey: .sectionName)
		self.card = try container.decodeIfPresent(String.self, forKey: .card)
		self.cardName = try container.decodeIfPresent(String.self, forKey: .cardName)
		self.isRequired = try container.decodeIfPresent(Bool.self, forKey: .isRequired) ?? false
		self.choices = try container.decodeIfPresent([EditableField.Choice].self, forKey: .choices)
		self.prefix = try container.decodeIfPresent(String.self, forKey: .prefix)
		self.source = try container.decodeIfPresent(String.self, forKey: .source)
		self.columns = try container.decodeIfPresent([EditableField.Column].self, forKey: .columns)
		self.images = try container.decodeIfPresent([EditableImage].self, forKey: .images)
		self.entries = try container.decodeIfPresent([EditableField.Choice].self, forKey: .entries)
		self.rows = try container.decodeIfPresent([EditableField.Row].self, forKey: .rows)
		self.rowCount = try container.decodeIfPresent(Int.self, forKey: .rowCount)
		self.maximumImageSize = try container.decodeIfPresent(EditableField.ImageSize.self, forKey: .maximumImageSize)
	}
}

// MARK: - ImageSize
extension EditableField {
	/// The width and height of an image in pixels.
	public struct ImageSize: Codable, Sendable, Hashable {
		// MARK: - Properties
		/// The width in pixels.
		public let width: Int

		/// The height in pixels.
		public let height: Int
	}
}

// MARK: - Row
extension EditableField {
	/// The description of a row of a row list field.
	public struct Row: Codable, Sendable, Hashable {
		// MARK: - Properties
		/// The text that names the row.
		public let text: String

		/// The line under the row's text.
		public let detail: String?

		/// The link to the row's picture.
		public let imageURL: String?
	}
}

// MARK: - Kind
extension EditableField {
	/// The kinds of input a field uses.
	public enum Kind: String, Codable, Sendable {
		// MARK: - Cases
		/// A line of text.
		case text

		/// Several paragraphs of text.
		case longText

		/// A whole number.
		case number

		/// A number with a fraction.
		case decimal

		/// A date.
		case date

		/// A date with a time.
		case dateTime

		/// A time of day.
		case time

		/// A switch.
		case `switch`

		/// A color.
		case color

		/// A menu of choices.
		case choice

		/// A list of names or links.
		case list

		/// A list of entries picked by search.
		case relations

		/// A list of rows with several columns.
		case rows

		/// A list of images.
		case images

		/// The order of an image list.
		case imageOrder

		/// One entry picked by search.
		case entry

		/// A kind this version doesn't know.
		case unknown

		// MARK: - Initializers
		public init(from decoder: Decoder) throws {
			let rawValue = try decoder.singleValueContainer().decode(String.self)
			self = Kind(rawValue: rawValue) ?? .unknown
		}
	}
}

// MARK: - Choice
extension EditableField {
	/// A choice of a menu field.
	public struct Choice: Codable, Sendable, Hashable {
		// MARK: - Properties
		/// The value the choice stores.
		public let value: ContributionValue

		/// The name of the choice.
		public let name: String
	}
}

// MARK: - Column
extension EditableField {
	/// A column of a row list field.
	public struct Column: Codable, Sendable, Hashable {
		// MARK: - Properties
		/// The key of the column.
		public let key: String

		/// The name of the column.
		public let name: String

		/// The kind of input the column uses.
		public let kind: EditableField.Kind

		/// Whether the column needs a value.
		public let isRequired: Bool

		/// The choices of a menu column.
		public let choices: [EditableField.Choice]?

		/// What the column searches to pick its entry.
		public let source: String?
	}
}
