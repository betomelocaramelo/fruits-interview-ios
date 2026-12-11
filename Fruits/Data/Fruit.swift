import Foundation

class Fruit {
    var id: String
    var name: String
    var emoji: String
    var priceCents: Int
    var isFavorite: Bool

    init(id: String, name: String, emoji: String, priceCents: Int, isFavorite: Bool) {
        self.id = id
        self.name = name
        self.emoji = emoji
        self.priceCents = priceCents
        self.isFavorite = isFavorite
    }
}
