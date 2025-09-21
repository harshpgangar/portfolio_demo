import UIKit

class UserHoldingView: UIView {
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 17, weight: .bold)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let quantityKeyValueView: KeyValueLabelView = {
        let view = KeyValueLabelView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    private let ltpKeyValueView: KeyValueLabelView = {
        let view = KeyValueLabelView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    private let pnlKeyValueView: KeyValueLabelView = {
        let view = KeyValueLabelView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.alignment = .fill
        stack.distribution = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let topStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.alignment = .fill
        stack.distribution = .equalCentering
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    private let bottomStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.alignment = .fill
        stack.distribution = .equalCentering
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        setupTopStackView()
        setupBottomStackView()
        stackView.addArrangedSubview(topStackView)
        stackView.addArrangedSubview(bottomStackView)
        addSubview(stackView)
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),
        ])
        // Ensure the view does not compress horizontally and expands to fill parent
        self.setContentHuggingPriority(.defaultLow, for: .horizontal)
        self.setContentCompressionResistancePriority(.required, for: .horizontal)
    }
    
    private func setupTopStackView() {
        topStackView.addArrangedSubview(titleLabel)
        topStackView.addArrangedSubview(ltpKeyValueView)
    }
    
    private func setupBottomStackView() {
        bottomStackView.addArrangedSubview(quantityKeyValueView)
        bottomStackView.addArrangedSubview(pnlKeyValueView)
    }
    
    func configure(data: UserHolding) {
        titleLabel.text = data.symbol
        quantityKeyValueView.configure(key: "Net Qty:", value: "\(data.quantity)")
        ltpKeyValueView.configure(key: "LTP:", value: String(format: "%.2f", data.ltp))
        pnlKeyValueView.configure(key: "P&L:", value: data.pnlValue.formatToINRLakhs())
    }
                                  

}
