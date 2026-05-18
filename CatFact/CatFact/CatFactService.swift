import Foundation

protocol CatFactServiceProtocol {
    func fetchCatFact() async throws -> CatFactResponse
    func fetchCatImage() async throws -> Data
}

struct CatFactResponse: Codable {
    let fact: String
    let length: Int
}

final class CatFactService: CatFactServiceProtocol {
    static let shared = CatFactService()

    private var requestLog: [Date] = []

    func fetchCatFact() async throws -> CatFactResponse {
        let url = URL(string: "https://catfact.ninja/fact")!
        let (data, _) = try await URLSession.shared.data(from: url)
        requestLog.append(Date())
        return try JSONDecoder().decode(CatFactResponse.self, from: data)
    }

    func fetchCatImage() async throws -> Data {
        let url = URL(string: "https://cataas.com/cat")!
        let (data, _) = try await URLSession.shared.data(from: url)
        requestLog.append(Date())
        return data
    }
}
