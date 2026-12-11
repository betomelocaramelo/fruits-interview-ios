import UIKit

class FruitListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    var tableView: UITableView!
    var spinner: UIActivityIndicatorView!
    var errorLabel: UILabel!
    var retryButton: UIButton!
    var refreshControl = UIRefreshControl()

    var fruits: [Fruit] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Fruits"
        view.backgroundColor = .white
        navigationController!.navigationBar.prefersLargeTitles = true

        tableView = UITableView(frame: view.bounds)
        tableView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(FruitCell.self, forCellReuseIdentifier: "FruitCell")
        tableView.isHidden = true
        refreshControl.addTarget(self, action: #selector(loadFruits), for: .valueChanged)
        tableView.refreshControl = refreshControl
        view.addSubview(tableView)

        spinner = UIActivityIndicatorView(style: .large)
        spinner.center = view.center
        view.addSubview(spinner)

        errorLabel = UILabel(frame: CGRect(x: 20, y: view.center.y - 60, width: view.bounds.width - 40, height: 60))
        errorLabel.textColor = .red
        errorLabel.textAlignment = .center
        errorLabel.numberOfLines = 0
        errorLabel.isHidden = true
        view.addSubview(errorLabel)

        retryButton = UIButton(type: .system)
        retryButton.frame = CGRect(x: view.center.x - 50, y: view.center.y + 10, width: 100, height: 44)
        retryButton.setTitle("Retry", for: .normal)
        retryButton.addTarget(self, action: #selector(loadFruits), for: .touchUpInside)
        retryButton.isHidden = true
        view.addSubview(retryButton)

        loadFruits()
    }

    @objc func loadFruits() {
        if !refreshControl.isRefreshing {
            spinner.startAnimating()
        }
        errorLabel.isHidden = true
        retryButton.isHidden = true

        FakeFruitBackend.shared.getFruits { data, error in
            if let error = error {
                DispatchQueue.main.async {
                    self.spinner.stopAnimating()
                    self.refreshControl.endRefreshing()
                    self.tableView.isHidden = true
                    self.errorLabel.text = "Something went wrong: " + error.localizedDescription
                    self.errorLabel.isHidden = false
                    self.retryButton.isHidden = false
                }
                return
            }

            let json = try! JSONSerialization.jsonObject(with: data!) as! [String: Any]
            let items = json["fruits"] as! [[String: Any]]
            for item in items {
                let id = item["id"] as! String
                let fruit = Fruit(
                    id: id,
                    name: item["name"] as! String,
                    emoji: item["emoji"] as! String,
                    priceCents: item["price_cents"] as! Int,
                    isFavorite: FavoritesStore.shared.favorites.contains(id)
                )
                self.fruits.append(fruit)
            }
            // Favorites first, then alphabetical.
            self.fruits.sort { a, b in
                if a.isFavorite != b.isFavorite {
                    return a.isFavorite
                }
                return a.name < b.name
            }

            DispatchQueue.main.async {
                self.spinner.stopAnimating()
                self.refreshControl.endRefreshing()
                self.tableView.isHidden = false
                self.tableView.reloadData()
            }
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return fruits.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "FruitCell", for: indexPath) as! FruitCell
        let fruit = fruits[indexPath.row]
        cell.emojiLabel.text = fruit.emoji
        cell.nameLabel.text = fruit.name
        cell.priceLabel.text = "$" + String(Double(fruit.priceCents) / 100.0)
        if fruit.priceCents > 1000 {
            cell.priceLabel.textColor = UIColor(red: 0.83, green: 0.18, blue: 0.18, alpha: 1.0)
        } else {
            cell.priceLabel.textColor = UIColor(red: 0.22, green: 0.56, blue: 0.24, alpha: 1.0)
        }
        cell.favoriteLabel.isHidden = !fruit.isFavorite
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let detail = FruitDetailViewController()
        detail.fruitId = fruits[indexPath.row].id
        navigationController!.pushViewController(detail, animated: true)
    }
}
