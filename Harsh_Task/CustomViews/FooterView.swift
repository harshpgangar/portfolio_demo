//
//  FooterView.swift
//  Harsh_Task
//
//  Created by Harsh Gangar on 24/08/25.
//


import UIKit

class FooterView: UIView {

    private let footerLabel: UILabel = {
        let label = UILabel()
        label.text = "This is a footer"
        label.textAlignment = .center
        label.textColor = .darkGray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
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
        backgroundColor = .systemGray5
        translatesAutoresizingMaskIntoConstraints = false

        addSubview(footerLabel)

        NSLayoutConstraint.activate([
            footerLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            footerLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}
