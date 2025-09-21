//
//  KeyValueRowView.swift
//  Harsh_Task
//
//  Created by Harsh Gangar on 17/09/25.
//

import UIKit

final class KeyValueRowView: UIView {
    private let keyLabel = UILabel()
    private let valueLabel: UILabel
    private var accessoryContainer = UIView()  // for arrow

    init(key: String, value: Double, isPnL: Bool = false) {
        if isPnL {
            let pnlLabel = PnLIndicatorLabel()
            pnlLabel.setPnLValue(value)
            self.valueLabel = pnlLabel
        } else {
            let label = UILabel()
            label.text = value.formatToINRLakhs()
            self.valueLabel = label
        }
        super.init(frame: .zero)
        setupView()
        keyLabel.text = key
    }

    required init?(coder: NSCoder) {
        self.valueLabel = UILabel()
        super.init(coder: coder)
        setupView()
    }

    private func setupView() {
        // stackView1: keyLabel + accessoryContainer (no gap)
        let stackView1 = UIStackView(arrangedSubviews: [
            keyLabel, accessoryContainer,
        ])
        stackView1.axis = .horizontal
        stackView1.spacing = 0  // <-- no space between keyLabel and accessoryContainer
        stackView1.translatesAutoresizingMaskIntoConstraints = false

        // main hStack: [stackView1, valueLabel]
        let hStack = UIStackView(arrangedSubviews: [stackView1, valueLabel])
        hStack.axis = .horizontal
        hStack.alignment = .trailing
        hStack.spacing = 8
        hStack.distribution = .fill
        hStack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(hStack)

        NSLayoutConstraint.activate([
            hStack.topAnchor.constraint(equalTo: topAnchor, constant: 4),
            hStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -4),
            hStack.leadingAnchor.constraint(
                equalTo: leadingAnchor, constant: 8),
            hStack.trailingAnchor.constraint(
                equalTo: trailingAnchor, constant: -8),
        ])

        // Ensure accessoryContainer doesn't stretch
        accessoryContainer.setContentHuggingPriority(
            .required, for: .horizontal)
        accessoryContainer.setContentCompressionResistancePriority(
            .required, for: .horizontal)

        // Let keyLabel expand if needed
        keyLabel.setContentHuggingPriority(.defaultLow, for: .horizontal)
    }

    func setAccessoryView(_ view: UIView?) {
        accessoryContainer.subviews.forEach { $0.removeFromSuperview() }
        if let view = view {
            accessoryContainer.addSubview(view)
            view.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                view.centerYAnchor.constraint(
                    equalTo: accessoryContainer.centerYAnchor),
                view.trailingAnchor.constraint(
                    equalTo: accessoryContainer.trailingAnchor),
            ])
        }
    }
}
