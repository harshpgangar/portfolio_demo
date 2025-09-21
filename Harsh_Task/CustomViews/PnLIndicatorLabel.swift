import UIKit

class PnLIndicatorLabel: UILabel {
    func setPnLValue(_ value: Double) {
        self.text = value.formatToINRLakhs()
        if value > 0 {
            self.textColor = UIColor.systemGreen
        } else if value < 0 {
            self.textColor = UIColor.systemRed
        } else {
            self.textColor = UIColor.label
        }
    }
}
