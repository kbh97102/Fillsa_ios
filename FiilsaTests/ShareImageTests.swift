import CoreGraphics
import Testing
import UIKit
@testable import Fiilsa

@Suite("Share exported image")
struct ShareImageTests {
    @Test @MainActor
    func cardExportKeepsAllFourCornersOpaque() throws {
        for page in [0, 1] {
            let image = try #require(ShareImageRenderer.render(
                quote: "위대한 사랑이 있는 곳에는 언제나 기적이 있다.",
                author: "윌라 캐더",
                selectedPage: page
            ))
            #expect(image.size == CGSize(width: 270, height: 400))
            let cgImage = try #require(image.cgImage)
            let width = cgImage.width
            let height = cgImage.height
            var pixels = [UInt8](repeating: 0, count: width * height * 4)
            let context = try #require(CGContext(
                data: &pixels,
                width: width,
                height: height,
                bitsPerComponent: 8,
                bytesPerRow: width * 4,
                space: CGColorSpaceCreateDeviceRGB(),
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
            ))
            context.draw(cgImage, in: CGRect(x: 0, y: 0, width: width, height: height))
            for (x, y) in [(0, 0), (width - 1, 0), (0, height - 1), (width - 1, height - 1)] {
                #expect(pixels[(y * width + x) * 4 + 3] == 255)
            }
        }
    }
}
