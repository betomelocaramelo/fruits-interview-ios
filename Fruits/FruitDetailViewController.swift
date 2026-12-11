import UIKit

class FruitDetailViewController: UIViewController {

    var fruitId: String!

    var spinner = UIActivityIndicatorView(style: .large)
    var errorLabel = UILabel()
    var scrollView = UIScrollView()
    var emojiLabel = UILabel()
    var nameLabel = UILabel()
    var priceLabel = UILabel()
    var descriptionLabel = UILabel()
    var originLabel = UILabel()
    var caloriesLabel = UILabel()
    var seasonsLabel = UILabel()
    var favoriteButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        spinner.center = view.center
        view.addSubview(spinner)

        errorLabel.frame = CGRect(x: 20, y: view.center.y - 30, width: view.bounds.width - 40, height: 60)
        errorLabel.textColor = .red
        errorLabel.textAlignment = .center
        errorLabel.isHidden = true
        view.addSubview(errorLabel)

        emojiLabel.font = UIFont.systemFont(ofSize: 96)
        nameLabel.font = UIFont.boldSystemFont(ofSize: 28)
        nameLabel.textColor = .black
        priceLabel.font = UIFont.systemFont(ofSize: 20)
        priceLabel.textColor = UIColor(red: 0.22, green: 0.56, blue: 0.24, alpha: 1.0)
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textColor = .black
        originLabel.textColor = .darkGray
        caloriesLabel.textColor = .darkGray
        seasonsLabel.textColor = .darkGray
        favoriteButton.titleLabel?.font = UIFont.systemFont(ofSize: 18)
        favoriteButton.addTarget(self, action: #selector(favoriteTapped), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [emojiLabel, nameLabel, priceLabel, descriptionLabel, originLabel, caloriesLabel, seasonsLabel, favoriteButton])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.isHidden = true
        scrollView.addSubview(stack)
        view.addSubview(scrollView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            stack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 24),
            stack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -24),
            stack.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -24),
        ])

        loadDetail()
    }

    func loadDetail() {
        spinner.startAnimating()

        FakeFruitBackend.shared.getFruitDetail(id: fruitId) { data, error in
            DispatchQueue.main.async {
                self.spinner.stopAnimating()
                if let error = error {
                    self.errorLabel.text = error.localizedDescription
                    self.errorLabel.isHidden = false
                    return
                }

                let obj = try! JSONSerialization.jsonObject(with: data!) as! [String: Any]
                self.title = obj["name"] as? String
                self.navigationController!.navigationBar.prefersLargeTitles = false

                self.emojiLabel.text = obj["emoji"] as? String
                self.nameLabel.text = obj["name"] as? String
                self.descriptionLabel.text = obj["description"] as? String
                self.originLabel.text = "Origin: " + (obj["origin"] as! String)
                self.priceLabel.text = "$" + String(Double(obj["price_cents"] as! Int) / 100.0)

                let calories = obj["calories"] as! Int
                var caloriesLabel = ""
                if calories < 40 {
                    caloriesLabel = "Light"
                } else if calories < 80 {
                    caloriesLabel = "Medium"
                } else {
                    caloriesLabel = "Energetic"
                }
                self.caloriesLabel.text = "\(calories) kcal (\(caloriesLabel))"

                let seasons = obj["seasons"] as! [String]
                var seasonsText = ""
                for (i, season) in seasons.enumerated() {
                    if i > 0 { seasonsText += ", " }
                    seasonsText += season
                }
                self.seasonsLabel.text = "Season: " + seasonsText

                self.updateFavoriteButton()
                self.scrollView.isHidden = false
            }
        }
    }

    @objc func favoriteTapped() {
        if FavoritesStore.shared.favorites.contains(fruitId) {
            FavoritesStore.shared.favorites.removeAll { $0 == fruitId }
        } else {
            FavoritesStore.shared.favorites.append(fruitId)
        }
        updateFavoriteButton()
    }

    func updateFavoriteButton() {
        if FavoritesStore.shared.favorites.contains(fruitId) {
            favoriteButton.setTitle("★ Favorite", for: .normal)
        } else {
            favoriteButton.setTitle("☆ Add to favorites", for: .normal)
        }
    }
}
