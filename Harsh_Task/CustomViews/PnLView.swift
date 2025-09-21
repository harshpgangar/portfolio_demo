//
//  PnLView.swift
//  Harsh_Task
//
//  Created by Harsh Gangar on 24/08/25.
//

import UIKit

struct KeyValueData {
    let key: String
    let value: Double
    let isAlwaysVisible: Bool // True for rows that should always be visible (like the main row)
    let isPnL: Bool // True if value should be styled as PnL
    
    init(key: String, value: Double, isAlwaysVisible: Bool = false, isPnL: Bool = false) {
        self.key = key
        self.value = value
        self.isAlwaysVisible = isAlwaysVisible
        self.isPnL = isPnL
    }
}

import UIKit

final class PnLView: UIView {
    
    private var isExpanded = false
    private let stackView = UIStackView()
    
    // Named tuple so we can use `.data` and `.view`
    private var rowViews: [(data: KeyValueData, view: KeyValueRowView)] = []
    
    private let arrowButton: UIButton = {
        let btn = UIButton(type: .system)
        let cfg = UIImage.SymbolConfiguration(pointSize: 16, weight: .bold)
        btn.setImage(UIImage(systemName: "chevron.down", withConfiguration: cfg), for: .normal)
        btn.tintColor = .label
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
        arrowButton.addTarget(self, action: #selector(toggleExpand), for: .touchUpInside)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
        arrowButton.addTarget(self, action: #selector(toggleExpand), for: .touchUpInside)
    }
    
    private func setupView() {
        backgroundColor = .systemGray6
        layer.cornerRadius = 12
        clipsToBounds = true
        
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 8
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(stackView)
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12)
        ])
    }
    
    // MARK: - Public API
    
    /// Provide data rows; view creates internal KeyValueRowView objects
    func configure(with rows: [KeyValueData]) {
        // preserve tuple labels when mapping
        rowViews = rows.map { (data: $0,
                               view: KeyValueRowView(key: $0.key,
                                                     value: $0.value,
                                                     isPnL: $0.isPnL))}
        isExpanded = false
        arrowButton.transform = .identity
        updateView(animated: false)
    }
    
    // MARK: - Expand/collapse
    
    @objc private func toggleExpand() {
        // if there are no rows, nothing to toggle
        guard !rowViews.isEmpty else { return }
        isExpanded.toggle()
        animateArrow()
        updateView(animated: true)
    }
    
    private func animateArrow() {
        // Use chevron.down initial: 0 = down (collapsed), pi = up (expanded)
        let rotation: CGFloat = isExpanded ? .pi : 0
        UIView.animate(withDuration: 0.25) {
            self.arrowButton.transform = CGAffineTransform(rotationAngle: rotation)
        }
    }
    
    private func updateView(animated: Bool) {
        // clear stack
        stackView.arrangedSubviews.forEach {
            stackView.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        
        guard !rowViews.isEmpty else { return }
        
        // Determine visible rows
        var visible: [(data: KeyValueData, view: KeyValueRowView)]
        if isExpanded {
            visible = rowViews
        } else {
            visible = rowViews.filter { $0.data.isAlwaysVisible }
            // if none are marked always visible, show the first row as fallback
            if visible.isEmpty {
                visible = [rowViews[0]]
            }
        }
        
        // Add each visible row to stack; remove accessory first
        for pair in visible {
            pair.view.setAccessoryView(nil)
            // ensure last row is tappable to toggle as well:
            removeTapRecognizers(from: pair.view)
            stackView.addArrangedSubview(pair.view)
        }
        
        // Attach arrow into the accessory area of the last visible row
        if let lastPair = visible.last {
            lastPair.view.setAccessoryView(arrowButton)
            // let tapping the whole last row toggle expansion too:
            let tap = UITapGestureRecognizer(target: self, action: #selector(toggleExpand))
            lastPair.view.addGestureRecognizer(tap)
        }
        
        if animated {
            UIView.animate(withDuration: 0.25) {
                self.layoutIfNeeded()
            }
        } else {
            layoutIfNeeded()
        }
    }
    
    // Helper: remove existing tap recognizers from a row to avoid duplicates
    private func removeTapRecognizers(from view: UIView) {
        guard let gestures = view.gestureRecognizers else { return }
        for g in gestures {
            if g is UITapGestureRecognizer {
                view.removeGestureRecognizer(g)
            }
        }
    }
}
