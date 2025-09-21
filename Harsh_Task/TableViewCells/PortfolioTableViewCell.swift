import UIKit

class PortfolioTableViewCell: UITableViewCell {
    static let identifier = "PortfolioTableViewCell"
    
    private let holdingvView: UserHoldingView = {
        let view = UserHoldingView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(holdingvView)
        NSLayoutConstraint.activate([
            holdingvView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            holdingvView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            holdingvView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            holdingvView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with data: UserHolding) {
        holdingvView.configure(data: data)
    }
}
