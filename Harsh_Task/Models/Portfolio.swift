// MARK: - Portfolio
class Portfolio: Codable {
    let data: DataClass

    init(data: DataClass) {
        self.data = data
    }
}

// MARK: - DataClass
class DataClass: Codable {
    let userHolding: [UserHolding]

    init(userHolding: [UserHolding]) {
        self.userHolding = userHolding
    }
    
    /// 1. Current value = Σ (ltp * quantity)
    var currentValue: Double {
        userHolding.reduce(0) { $0 + ($1.ltp * Double($1.quantity)) }
    }
    
    /// 2. Total investment = Σ (avgPrice * quantity)
    var totalInvestment: Double {
        userHolding.reduce(0) { $0 + ($1.avgPrice * Double($1.quantity)) }
    }
    
    /// 3. Total PNL = Current value - Total Investment
    var totalPNL: Double {
        currentValue - totalInvestment
    }
    
    /// 4. Today’s PNL = Σ ((close - ltp) * quantity)
    var todaysPNL: Double {
        userHolding.reduce(0) { $0 + (($1.close - $1.ltp) * Double($1.quantity)) }
    }
}

// MARK: - UserHolding
class UserHolding: Codable {
    let symbol: String
    let quantity: Int
    let ltp, avgPrice, close: Double
    
    var pnlValue : Double {
       return (ltp - avgPrice) * Double(quantity)
    }

    init(symbol: String, quantity: Int, ltp: Double, avgPrice: Double, close: Double) {
        self.symbol = symbol
        self.quantity = quantity
        self.ltp = ltp
        self.avgPrice = avgPrice
        self.close = close
    }
}
