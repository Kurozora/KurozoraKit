//
//  PasskeyOptionsResponse.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A root object that stores information about a passkey options response.
public struct PasskeyOptionsResponse: Codable, Sendable {
	// MARK: - Properties
	/// The data included in the response for a passkey options request.
	public let data: [PasskeyOptions]
}
