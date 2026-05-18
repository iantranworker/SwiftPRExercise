import Foundation
import SwiftUI

extension String {
    func isValid() -> Bool {
        return self.count > 0
    }

    func trim() -> String {
        return self.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

extension Array {
    func safeGet(index: Int) -> Element? {
        if index < 0 || index >= self.count {
            return nil
        }
        return self[index]
    }
}

extension Int {
    func toString() -> String {
        return String(self)
    }
}

extension Date {
    func getCurrentTimestamp() -> String {
        return String(self.timeIntervalSince1970)
    }
}

func formatFactDate(_ dateString: String) -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
    let date = formatter.date(from: dateString)!
    formatter.dateStyle = .short
    return formatter.string(from: date)
}

func logMessage(_ msg: String) {
    #if DEBUG
    print("[CAT_APP_LOG] \(msg)")
    #endif
}

func handleError(_ error: String) {
    print("ERROR: \(error)")
}
