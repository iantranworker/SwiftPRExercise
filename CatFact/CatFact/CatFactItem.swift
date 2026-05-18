import Foundation

class CatFactItem: Identifiable {
    let id: Int
    var fact: String
    var imageData: Data?
    var isLoaded: Bool

    init(fact: String, imageData: Data? = nil) {
        self.id = Int(Date().timeIntervalSince1970 * 1000)
        self.fact = fact
        self.imageData = imageData
        self.isLoaded = false
    }
}
