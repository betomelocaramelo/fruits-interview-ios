import UIKit

class FruitCell: UITableViewCell {

    var emojiLabel = UILabel()
    var nameLabel = UILabel()
    var priceLabel = UILabel()
    var favoriteLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        emojiLabel.font = UIFont.systemFont(ofSize: 32)
        nameLabel.font = UIFont.systemFont(ofSize: 18)
        nameLabel.textColor = .black
        priceLabel.font = UIFont.boldSystemFont(ofSize: 16)
        favoriteLabel.text = "★"
        favoriteLabel.textColor = UIColor(red: 1.0, green: 0.63, blue: 0.0, alpha: 1.0)

        for label in [emojiLabel, nameLabel, favoriteLabel, priceLabel] {
            label.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview(label)
        }

        NSLayoutConstraint.activate([
            emojiLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            emojiLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            emojiLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            nameLabel.leadingAnchor.constraint(equalTo: emojiLabel.trailingAnchor, constant: 16),
            nameLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            favoriteLabel.trailingAnchor.constraint(equalTo: priceLabel.leadingAnchor, constant: -12),
            favoriteLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            priceLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
