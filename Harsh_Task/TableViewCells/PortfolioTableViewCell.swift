import UIKit

class PortfolioTableViewCell: UITableViewCell {
    static let identifier = "PortfolioTableViewCell"
    
    private let keyValueView: KeyValueLabelView = {
        let view = KeyValueLabelView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(keyValueView)
        NSLayoutConstraint.activate([
            keyValueView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            keyValueView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            keyValueView.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -16)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with data: UserHolding) {
        keyValueView.configure(key: "Net Qty:", value: "\(data.quantity)")
    }
}
