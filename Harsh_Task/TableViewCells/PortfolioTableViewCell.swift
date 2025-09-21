import UIKit

class PortfolioTableViewCell: UITableViewCell {
    static let identifier = "PortfolioTableViewCell"
    
    private let keyValueView: UserHoldingView = {
        let view = UserHoldingView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(keyValueView)
        contentView.backgroundColor = .green
        NSLayoutConstraint.activate([
            keyValueView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            keyValueView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            keyValueView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            keyValueView.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -(16))
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with data: UserHolding) {
        keyValueView.configure(data: data)
    }
}
