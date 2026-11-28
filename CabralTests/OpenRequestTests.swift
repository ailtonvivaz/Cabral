import Foundation
import Testing

@testable import Cabral

struct OpenRequestTests {
    @Test(arguments: ["https://example.com", "http://example.com/a", "HTTPS://EXAMPLE.COM"])
    func acceptsWebLinks(_ string: String) {
        #expect(OpenRequest.accepts(URL(string: string)!))
    }

    @Test func acceptsLocalFiles() {
        #expect(OpenRequest.accepts(URL(filePath: "/tmp/page.html")))
    }

    @Test(arguments: ["mailto:someone@example.com", "ftp://example.com", "cabral://open"])
    func ignoresOtherSchemes(_ string: String) {
        #expect(!OpenRequest.accepts(URL(string: string)!))
    }
}
