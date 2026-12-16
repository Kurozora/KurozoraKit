//
//  EpisodeToolForm.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// The episode tools of a season with the chosen tool's inputs and preview.
public struct EpisodeToolForm: Codable, Sendable {
	// MARK: - Properties
	/// Every tool.
	public let tools: [EpisodeToolForm.Tool]

	/// The key of the chosen tool.
	public let tool: String

	/// What the chosen tool does.
	public let description: String

	/// The inputs of the chosen tool.
	public let fields: [EpisodeToolForm.Field]

	/// What the chosen tool would change, in words.
	public let summary: String

	/// The episodes the chosen tool would change.
	public let rows: [EpisodeToolForm.Row]

	/// The reasons the chosen tool can't run.
	public let blockers: [String]

	/// Whether the chosen tool has something to do.
	public let canApply: Bool

	/// Whether the chosen tool's changes take a note.
	public let takesNote: Bool
}

// MARK: - Nested Types
extension EpisodeToolForm {
	/// An episode tool.
	public struct Tool: Codable, Sendable {
		/// The key of the tool.
		public let key: String

		/// The name of the tool.
		public let name: String
	}

	/// An input of an episode tool.
	public struct Field: Codable, Sendable {
		/// The key of the input.
		public let key: String

		/// The name of the input.
		public let name: String

		/// The kind of the input.
		public let kind: String

		/// The placeholder of the input.
		public let placeholder: String?

		/// The choices of a choice input, or the picked record of a search input.
		public let choices: [EpisodeToolForm.Choice]?

		/// The field whose search a search input uses.
		public let source: String?

		/// The value the input starts with.
		public let value: String?
	}

	/// A choice of an input.
	public struct Choice: Codable, Sendable {
		/// The value of the choice.
		public let value: String

		/// The name of the choice.
		public let name: String
	}

	/// An episode a tool would change.
	public struct Row: Codable, Sendable {
		/// The title of the episode.
		public let title: String

		/// What changes.
		public let detail: String?
	}
}

/// A root object that stores the episode tools of a season.
public struct EpisodeToolFormResponse: Codable, Sendable {
	// MARK: - Properties
	/// The episode tools.
	public let data: EpisodeToolForm
}
