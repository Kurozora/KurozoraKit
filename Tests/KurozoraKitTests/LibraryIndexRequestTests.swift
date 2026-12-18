//
//  LibraryIndexRequestTests.swift
//  KurozoraKitTests
//
//  Created by Khoren Katklian on 07/12/2026.
//  MIT License
//

import XCTest
@testable import KurozoraKit

final class LibraryIndexRequestTests: XCTestCase {
	// MARK: - Properties
	private static let fixture = #"""
	{
		"data": {
			"relationships": {
				"entries": [
					{
						"id": "11",
						"kind": 0,
						"trackableID": "7",
						"status": 1,
						"rewatchCount": 0,
						"isHidden": false,
						"startedAt": null,
						"endedAt": null,
						"createdAt": 1764000000,
						"updatedAt": 1764100000,
						"deletedAt": null,
						"isFavorited": true,
						"favoritedAt": 1764050000,
						"isReminded": false,
						"remindedAt": null,
						"review": {
							"id": "3",
							"score": 4.5,
							"description": null,
							"isSpoiler": false,
							"recommendation": null,
							"createdAt": 1764060000,
							"updatedAt": 1764060000
						}
					}
				],
				"trackables": [
					{
						"id": "7",
						"kind": 0,
						"slug": "frieren",
						"title": "Frieren",
						"sortTitle": "frieren",
						"tagline": null,
						"poster": null,
						"banner": null,
						"genresLocalized": "Adventure, Drama",
						"studioName": "Madhouse",
						"mediaTypeID": 1,
						"mediaTypeName": "TV",
						"statusID": 2,
						"statusName": "Finished Airing",
						"airingDate": null,
						"airTime": null,
						"durationCount": 1440,
						"popularityRank": 12,
						"publicRating": 4.8,
						"tvRatingID": 3,
						"tvRatingName": "PG-13",
						"sourceID": 4,
						"countryOfOrigin": "JP",
						"isNSFW": false,
						"scheduleDay": 5,
						"scheduleSeason": 3,
						"episodeCount": 28,
						"seasonCount": 1,
						"firstAired": 1695945600,
						"lastAired": 1711670400
					}
				]
			}
		}
	}
	"""#

	// MARK: - Setup
	override func setUp() {
		super.setUp()
		MockURLProtocol.reset()
	}

	override func tearDown() {
		MockURLProtocol.reset()
		super.tearDown()
	}

	// MARK: - Tests
	func testRequestTargetsTheUsersLibraryIndexWithKind() async throws {
		let kurozoraKit = self.makeKurozoraKit(statusCode: 200, body: Self.fixture)

		_ = try await kurozoraKit.libraryIndex(forUser: UserIdentity(id: KurozoraItemID("42")), kind: .literatures).response()

		let captured = try XCTUnwrap(MockURLProtocol.capturedRequests.last)
		let components = try XCTUnwrap(captured.url.flatMap { URLComponents(url: $0, resolvingAgainstBaseURL: false) })
		XCTAssertEqual(captured.httpMethod, "GET")
		XCTAssertEqual(components.path, "/v1/users/42/library/index")
		XCTAssertEqual(components.queryItems?.first { $0.name == "kind" }?.value, "1")
	}

	func testResponseDecodesEntriesAndTrackables() async throws {
		let kurozoraKit = self.makeKurozoraKit(statusCode: 200, body: Self.fixture)

		let response = try await kurozoraKit.libraryIndex(forUser: UserIdentity(id: KurozoraItemID("42")), kind: .shows).response()

		let entry = try XCTUnwrap(response.data.relationships.entries.first)
		let trackable = try XCTUnwrap(response.data.relationships.trackables.first)
		XCTAssertEqual(entry.trackableID, "7")
		XCTAssertEqual(entry.status, 1)
		XCTAssertTrue(entry.isFavorited)
		XCTAssertEqual(entry.review?.score, 4.5)
		XCTAssertEqual(trackable.id, "7")
		XCTAssertEqual(trackable.title, "Frieren")
		XCTAssertEqual(trackable.episodeCount, 28)
	}

	func testNotModifiedResponseReturnsNotModified() async throws {
		let kurozoraKit = self.makeKurozoraKit(statusCode: 304, body: "")

		let response = try await kurozoraKit.libraryIndex(forUser: UserIdentity(id: KurozoraItemID("42")), kind: .shows).response(ifNoneMatch: #""abc""#)

		let captured = try XCTUnwrap(MockURLProtocol.capturedRequests.last)
		XCTAssertEqual(captured.value(forHTTPHeaderField: "If-None-Match"), #""abc""#)

		switch response {
		case .notModified:
			break
		case .modified:
			XCTFail("Expected a not-modified response")
		}
	}

	// MARK: - Helpers
	/// A client whose requests return the given status and body.
	private func makeKurozoraKit(statusCode: Int, body: String) -> KurozoraKit {
		MockURLProtocol.requestHandler = { request in
			let url = try XCTUnwrap(request.url)
			let response = try XCTUnwrap(HTTPURLResponse(url: url, statusCode: statusCode, httpVersion: "HTTP/1.1", headerFields: ["ETag": #""abc""#]))
			return (response, Data(body.utf8))
		}

		let configuration = URLSessionConfiguration.ephemeral
		configuration.protocolClasses = [MockURLProtocol.self]
		let kurozoraKit = KurozoraKit(apiKey: "key", authenticationKey: "token")
		kurozoraKit.client = KKNetworkClient(baseURL: "https://api.example.test/v1/", session: URLSession(configuration: configuration))
		return kurozoraKit
	}
}
