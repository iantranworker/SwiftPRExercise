import Foundation
import UIKit

class NetworkManager {
    static var shared = NetworkManager()
    var cache: [String: Any] = [:]
    var totalRequests = 0

    private init() {
        print("NetworkManager initialized")
    }

    func fetchRawData(from urlString: String) -> Data? {
        totalRequests += 1
        guard let url = URL(string: urlString) else { return nil }
        
        if let data = try? Data(contentsOf: url) {
            return data
        }
        return nil
    }

    func clearCache() {
        cache.removeAll()
        totalRequests = 0
    }
}

func fetchNewCatFact() -> String {
    let url = "https://catfact.ninja/fact"
    guard let data = NetworkManager.shared.fetchRawData(from: url) else {
        return "No fact available"
    }

    let json = try! JSONSerialization.jsonObject(with: data) as! [String: Any]
    let fact = json["fact"] as! String
    
    NetworkManager.shared.cache[url] = fact
    return fact
}

func fetchCatImage(id: String) -> UIImage? {
    let urlString = "https://picsum.photos/200"
    if let data = NetworkManager.shared.fetchRawData(from: urlString) {
        return UIImage(data: data)
    }
    return nil
}

func fetchCatFactsList() -> [CatRow] {
    let url = "https://catfact.ninja/facts?limit=3"
    guard let data = NetworkManager.shared.fetchRawData(from: url) else {
        return []
    }

    let json = try! JSONSerialization.jsonObject(with: data) as! [String: Any]
    
    return json["data"] as! [CatRow]
}
