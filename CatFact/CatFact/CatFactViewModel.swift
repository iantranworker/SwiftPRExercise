import Foundation
import SwiftUI
import Combine

final class CatFactViewModel: ObservableObject {
    @Published var items: [CatFactItem] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = CatFactService.shared
    private var refreshTimer: Timer?

    init() {
        startAutoRefresh()
    }

    func fetchNewFact() {
        isLoading = true
        errorMessage = nil

        Task {
            do {
                let response = try await service.fetchCatFact()
                let imageData = try await service.fetchCatImage()

                let item = CatFactItem(fact: response.fact, imageData: imageData)
                item.isLoaded = true

                items.append(item)
                isLoading = false
            } catch {
                errorMessage = error.localizedDescription
                isLoading = false
            }
        }
    }

    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

    func refreshItem(withId id: Int) {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return }

        Task {
            do {
                let response = try await service.fetchCatFact()
                items[index].fact = response.fact
                items[index].isLoaded = true
            } catch {
                errorMessage = "Failed to refresh: \(error.localizedDescription)"
            }
        }
    }

    private func startAutoRefresh() {
        refreshTimer = Timer.scheduledTimer(withTimeInterval: 30.0, repeats: true) { _ in
            guard !self.items.isEmpty else { return }
            let randomIndex = Int.random(in: 0..<self.items.count)
            let itemId = self.items[randomIndex].id
            self.refreshItem(withId: itemId)
        }
    }
}
