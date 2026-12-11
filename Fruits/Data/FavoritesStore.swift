import Foundation

class FavoritesStore {
    static let shared = FavoritesStore()
    var favorites: [String] = []
}
