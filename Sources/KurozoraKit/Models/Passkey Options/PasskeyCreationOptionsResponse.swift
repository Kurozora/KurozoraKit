//
//  PasskeyCreationOptionsResponse.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A root object that stores information about a passkey creation options response.
public struct PasskeyCreationOptionsResponse: Codable, Sendable {
	// MARK: - Properties
	/// The data included in the response for a passkey creation options request.
	public let data: [PasskeyCreationOptions]
}
