import Foundation

/// Fake remote backend. Treat it as a server you do not own: do NOT modify this file.
///
/// - Responses are raw JSON `Data`, delivered on a background queue after `latency` seconds.
/// - `getFruits` fails on the 1st call and then every 4th call (5th, 9th, ...), like a flaky server.
/// - `getFruitDetail` always fails for "durian" (HTTP 500).
final class FakeFruitBackend {

    static let shared = FakeFruitBackend()

    struct BackendError: LocalizedError {
        let code: Int
        let message: String
        var errorDescription: String? { "HTTP \(code): \(message)" }
    }

    private let latency: TimeInterval = 1.2
    private let failingFruitId = "durian"
    private let failEveryNListCalls = 4
    private let queue = DispatchQueue(label: "fake-backend")
    private var listCalls = 0

    private struct Record {
        let id: String
        let name: String
        let emoji: String
        let priceCents: Int
        let calories: Int
        let origin: String
        let description: String
        let seasons: [String]

        var summary: [String: Any] {
            ["id": id, "name": name, "emoji": emoji, "price_cents": priceCents]
        }

        var detail: [String: Any] {
            ["id": id, "name": name, "emoji": emoji, "price_cents": priceCents, "calories": calories,
             "origin": origin, "description": description, "seasons": seasons]
        }
    }

    private let catalog: [Record] = [
        Record(id: "apple", name: "Apple", emoji: "🍎", priceCents: 250, calories: 52, origin: "Kazakhstan", description: "Crisp and sweet, the classic snack.", seasons: ["autumn", "winter"]),
        Record(id: "banana", name: "Banana", emoji: "🍌", priceCents: 120, calories: 89, origin: "Ecuador", description: "Soft, sweet and full of potassium.", seasons: ["all year"]),
        Record(id: "cherry", name: "Cherry", emoji: "🍒", priceCents: 890, calories: 50, origin: "Chile", description: "Small, dark and juicy.", seasons: ["summer"]),
        Record(id: "durian", name: "Durian", emoji: "🍈", priceCents: 4500, calories: 147, origin: "Thailand", description: "Loved and hated in equal measure.", seasons: ["summer"]),
        Record(id: "grape", name: "Grape", emoji: "🍇", priceCents: 540, calories: 69, origin: "Italy", description: "Grows in bunches, great for wine.", seasons: ["autumn"]),
        Record(id: "kiwi", name: "Kiwi", emoji: "🥝", priceCents: 175, calories: 61, origin: "New Zealand", description: "Fuzzy outside, bright green inside.", seasons: ["winter", "spring"]),
        Record(id: "lemon", name: "Lemon", emoji: "🍋", priceCents: 90, calories: 29, origin: "Spain", description: "Sour, bright and essential in a kitchen.", seasons: ["all year"]),
        Record(id: "mango", name: "Mango", emoji: "🥭", priceCents: 310, calories: 60, origin: "Colombia", description: "Tropical, sweet and fragrant.", seasons: ["spring", "summer"]),
        Record(id: "peach", name: "Peach", emoji: "🍑", priceCents: 280, calories: 39, origin: "Georgia", description: "Velvety skin and a juicy center.", seasons: ["summer"]),
        Record(id: "pineapple", name: "Pineapple", emoji: "🍍", priceCents: 600, calories: 50, origin: "Costa Rica", description: "Spiky outside, tangy inside.", seasons: ["all year"]),
        Record(id: "strawberry", name: "Strawberry", emoji: "🍓", priceCents: 720, calories: 32, origin: "Mexico", description: "The only fruit with seeds outside.", seasons: ["spring"]),
        Record(id: "watermelon", name: "Watermelon", emoji: "🍉", priceCents: 1500, calories: 30, origin: "Brazil", description: "Mostly water, fully summer.", seasons: ["summer"]),
    ]

    /// GET /fruits
    func getFruits(completion: @escaping (Data?, Error?) -> Void) {
        queue.asyncAfter(deadline: .now() + latency) { [self] in
            listCalls += 1
            if listCalls % failEveryNListCalls == 1 {
                completion(nil, BackendError(code: 503, message: "Service unavailable"))
                return
            }
            let body: [String: Any] = ["fruits": catalog.map { $0.summary }]
            completion(try? JSONSerialization.data(withJSONObject: body), nil)
        }
    }

    /// GET /fruits/{id}
    func getFruitDetail(id: String, completion: @escaping (Data?, Error?) -> Void) {
        queue.asyncAfter(deadline: .now() + latency) { [self] in
            guard let record = catalog.first(where: { $0.id == id }) else {
                completion(nil, BackendError(code: 404, message: "Fruit \(id) not found"))
                return
            }
            if record.id == failingFruitId {
                completion(nil, BackendError(code: 500, message: "Internal server error"))
                return
            }
            completion(try? JSONSerialization.data(withJSONObject: record.detail), nil)
        }
    }
}
