import Foundation

/// Minimal RSS 2.0 parser for NCMEC `XmlServlet` feeds.
final class RSSParser: NSObject, XMLParserDelegate {
    private var items: [FeedItem] = []
    private var inItem = false
    private var currentElement: String?
    private var titleBuf = ""
    private var linkBuf = ""
    private var guidBuf = ""
    private var descBuf = ""
    private var dateBuf = ""

    func parse(data: Data) throws -> [FeedItem] {
        items = []
        let parser = XMLParser(data: data)
        parser.delegate = self
        guard parser.parse() else {
            throw FeedServiceError.parseFailed
        }
        return items.sorted { a, b in
            switch (a.published, b.published) {
            case let (x?, y?): return x > y
            case (_?, nil): return true
            case (nil, _?): return false
            case (nil, nil): return a.title < b.title
            }
        }
    }

    func parser(_ parser: XMLParser, didStartElement name: String, namespaceURI: String?, qualifiedName qName: String?, attributes attributeDict: [String: String] = [:]) {
        if name == "item" {
            inItem = true
            titleBuf = ""
            linkBuf = ""
            guidBuf = ""
            descBuf = ""
            dateBuf = ""
        }
        currentElement = name
    }

    func parser(_ parser: XMLParser, foundCharacters string: String) {
        guard inItem, let el = currentElement else { return }
        let trimmed = string.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty { return }
        switch el {
        case "title": titleBuf += string
        case "link": linkBuf += string
        case "guid": guidBuf += string
        case "description": descBuf += string
        case "pubDate": dateBuf += string
        default: break
        }
    }

    func parser(_ parser: XMLParser, foundCDATA CDATA: Data) {
        guard inItem, let el = currentElement else { return }
        let s = String(data: CDATA, encoding: .utf8) ?? ""
        switch el {
        case "title": titleBuf += s
        case "description": descBuf += s
        default: break
        }
    }

    func parser(_ parser: XMLParser, didEndElement name: String, namespaceURI: String?, qualifiedName qName: String?) {
        if name == "item" {
            flushItem()
            inItem = false
        }
        currentElement = nil
    }

    private func flushItem() {
        let title = titleBuf.trimmingCharacters(in: .whitespacesAndNewlines)
        let linkStr = linkBuf.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let url = URL(string: linkStr), !title.isEmpty else { return }

        let id = guidBuf.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            ? linkStr
            : guidBuf.trimmingCharacters(in: .whitespacesAndNewlines)

        let summary = Self.cleanSummary(descBuf)
        let pub = Self.parsePubDate(dateBuf.trimmingCharacters(in: .whitespacesAndNewlines))

        items.append(FeedItem(id: id, title: title, detailURL: url, published: pub, summary: summary))
    }

    private static func cleanSummary(_ raw: String) -> String? {
        let t = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !t.isEmpty else { return nil }
        let noTags = t.replacingOccurrences(of: "<[^>]+>", with: " ", options: .regularExpression)
        let collapsed = noTags.replacingOccurrences(of: "\\s+", with: " ", options: .regularExpression)
        let out = collapsed.trimmingCharacters(in: .whitespacesAndNewlines)
        return out.isEmpty ? nil : out
    }

    private static func parsePubDate(_ s: String) -> Date? {
        guard !s.isEmpty else { return nil }
        let f = DateFormatter()
        f.locale = Locale(identifier: "en_US_POSIX")
        f.timeZone = TimeZone(secondsFromGMT: 0)
        let formats = [
            "EEE, dd MMM yyyy HH:mm:ss zzz",
            "EEE, dd MMM yyyy HH:mm:ss Z",
            "EEE, dd MMM yyyy HH:mm:ss z",
        ]
        for fmt in formats {
            f.dateFormat = fmt
            if let d = f.date(from: s) { return d }
        }
        return nil
    }
}
