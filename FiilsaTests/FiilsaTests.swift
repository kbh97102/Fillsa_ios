//
//  FiilsaTests.swift
//  FiilsaTests
//
//  Created by 강보훈 on 6/13/26.
//

import Testing
import Foundation
import SwiftUI
import UIKit
import Alamofire
@testable import Fiilsa

struct FiilsaTests {

    @Test func dailyQuote_decodesMemberPayloadWithoutQuoteDate() throws {
        let responseBody = """
        {
          "likeYn": "N",
          "imagePath": null,
          "dailyQuoteSeq": 30419,
          "korQuote": "아무것도 모르는 것보다는 쓸모없는 것이라도 아는 편이 낫다.",
          "engQuote": "It is better to know useless things than to know nothing.",
          "korAuthor": "세네카",
          "engAuthor": "Seneca",
          "authorUrl": "https://ko.wikipedia.org/wiki/세네카"
        }
        """

        let quote = try JSONDecoder().decode(DailyQuote.self, from: Data(responseBody.utf8))

        #expect(quote.dailyQuoteSeq == 30419)
        #expect(quote.quoteDate == "")
    }

    @Test func pushRegistrationRequest_usesServerFieldNames() throws {
        let request = PushRegistrationRequest(
            deviceId: "device-id",
            pushToken: "fcm-token",
            agreed: true
        )

        let data = try JSONEncoder().encode(request)
        let body = try JSONSerialization.jsonObject(with: data) as? [String: Any]

        #expect(body?["deviceId"] as? String == "device-id")
        #expect(body?["pushToken"] as? String == "fcm-token")
        #expect(body?["agreed"] as? Bool == true)
    }

    @Test func deviceData_omitsPushFieldsWhenFCMTokenIsUnavailable() throws {
        let deviceData = DeviceData(
            deviceId: "device-id",
            osType: "IOS",
            appVersion: "1.0.26",
            osVersion: "18.0",
            deviceModel: "iPhone",
            pushToken: nil,
            pushAgreed: nil
        )

        let data = try JSONEncoder().encode(deviceData)
        let body = try JSONSerialization.jsonObject(with: data) as? [String: Any]

        #expect(body?["pushToken"] == nil)
        #expect(body?["pushAgreed"] == nil)
    }

    @Test func apiClient_acceptsEmpty200ResponseForEmptyResponse() async throws {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [EmptySuccessURLProtocol.self]
        let client = APIClient(session: Session(configuration: configuration))
        let request = APIRequest<EmptyRequestBody>(method: .delete, path: "/empty")

        _ = try await client.send(request, responseType: EmptyResponse.self)
    }

    @Test @MainActor func ordinaryRequestEmitsRequiredUpdateFor1007() async throws {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [UnsupportedVersionURLProtocol.self]
        let client = APIClient(session: Session(configuration: configuration))
        let events = AsyncStream<Void>.makeStream()
        let token = NotificationCenter.default.addObserver(
            forName: .fillsaUpdateRequired, object: nil, queue: nil
        ) { _ in events.continuation.yield(()) }
        defer { NotificationCenter.default.removeObserver(token) }
        do {
            _ = try await DefaultCommonRepository(apiClient: client).getPopupGeneral()
            Issue.record("Expected unsupported version error")
        } catch let error as ErrorResponse {
            #expect(error.errorCode == 1007)
        }
        events.continuation.finish()
        var iterator = events.stream.makeAsyncIterator()
        let event = await iterator.next()
        #expect(event != nil)
    }

    @Test func emptyVersionResponseMeansSupported() async throws {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [EmptySuccessURLProtocol.self]
        let client = APIClient(session: Session(configuration: configuration))
        let repository = DefaultCommonRepository(apiClient: client)
        let result = try await repository.getPopupVersionUpdate(currentVersion: APIAppVersion.current)
        #expect(result == nil)
    }

    @Test func emptyActiveBannerResponseMeansNoBanner() async throws {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [EmptySuccessURLProtocol.self]
        let client = APIClient(session: Session(configuration: configuration))
        let repository = DefaultCommonRepository(apiClient: client)
        let result = try await repository.getActiveBanner()
        #expect(result == nil)
    }

    @Test func apiClientEmitsOneTimingWithoutQueryOrBody() async throws {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [EmptySuccessURLProtocol.self]
        let traces = AsyncStream<APIRequestTiming>.makeStream()
        let client = APIClient(
            session: Session(configuration: configuration),
            onTiming: { traces.continuation.yield($0) }
        )
        let request = APIRequest<EmptyRequestBody>(
            method: .get,
            path: "/api/test",
            queryItems: [.init(name: "answer", value: "private-text")]
        )

        _ = try await client.send(request, responseType: EmptyResponse.self)
        traces.continuation.finish()
        var iterator = traces.stream.makeAsyncIterator()
        let timing = try #require(await iterator.next())

        #expect(timing.method == "GET")
        #expect(timing.path == "/api/test")
        #expect(timing.outcome == .success)
        #expect(timing.requestMilliseconds >= 0)
        #expect(timing.decodeMilliseconds >= 0)
        #expect(timing.totalMilliseconds >= timing.requestMilliseconds)
        #expect(await iterator.next() == nil)
    }

    @Test @MainActor func noticeList_usesFigmaTextColorsInDarkMode() {
        let lightTrait = UITraitCollection(userInterfaceStyle: .light)
        let darkTrait = UITraitCollection(userInterfaceStyle: .dark)

        #expect(resolvedHex(NoticeListPalette.date, trait: lightTrait) == 0x9E9E9E)
        #expect(resolvedHex(NoticeListPalette.title, trait: lightTrait) == 0x212121)
        #expect(resolvedHex(NoticeListPalette.date, trait: darkTrait) == 0xE0E0E0)
        #expect(resolvedHex(NoticeListPalette.title, trait: darkTrait) == 0xFFFFFF)
    }

    @MainActor
    private func resolvedHex(_ color: Color, trait: UITraitCollection) -> UInt? {
        let resolvedColor = UIColor(color).resolvedColor(with: trait)
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0

        guard resolvedColor.getRed(&red, green: &green, blue: &blue, alpha: &alpha) else {
            return nil
        }

        return (UInt((red * 255).rounded()) << 16)
            | (UInt((green * 255).rounded()) << 8)
            | UInt((blue * 255).rounded())
    }

}

private final class EmptySuccessURLProtocol: URLProtocol {
    override class func canInit(with request: URLRequest) -> Bool {
        true
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {
        let response = HTTPURLResponse(
            url: request.url!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: ["Content-Length": "0"]
        )!
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}

private final class UnsupportedVersionURLProtocol: URLProtocol {
    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }
    override func startLoading() {
        let response = HTTPURLResponse(url: request.url!, statusCode: 500, httpVersion: nil, headerFields: nil)!
        let payload = #"{"timestamp":"","httpStatus":500,"errorCode":1007,"message":"Unsupported app version."}"#
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: Data(payload.utf8))
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}
