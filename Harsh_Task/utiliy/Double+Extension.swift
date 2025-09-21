//
//  utility.swift
//  Harsh_Task
//
//  Created by Harsh Gangar on 21/09/25.
//

import Foundation

extension Double {
    func formatToINRLakhs() -> String {
        let numberFormatter = NumberFormatter()
        numberFormatter.locale = Locale(identifier: "en_IN")
        numberFormatter.numberStyle = .decimal
        numberFormatter.groupingSize = 3
        numberFormatter.secondaryGroupingSize = 2
        numberFormatter.usesGroupingSeparator = true
        let absValue = abs(self)
        let sign = self < 0 ? "-" : ""
        if let formatted = numberFormatter.string(from: NSNumber(value: absValue)) {
            return "\(sign)\u{20B9}" + formatted
        } else {
            return "\(sign)\u{20B9}\(absValue)"
        }
    }
}

// Usage: 100000.0.formatToINRLakhs() // ₹ 1,00,000; (-100000.0).formatToINRLakhs() // -₹ 1,00,000
