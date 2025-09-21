//
//  PortfolioViewModel.swift
//  Harsh_Task
//
//  Created by Harsh Gangar on 23/08/25.
//

import Foundation

class PortfolioViewModel: NSObject {
    private var apiClient: APIClient!
    var portfolio: Portfolio? {
        didSet {
            onPortfolioUpdate?()   // 🔑 notify whenever updated
        }
    }
    
    var onPortfolioUpdate: (() -> Void)?

    override init() {
        super.init()
        self.apiClient = APIClient()
    }

    func getPorfolioValue() {
        apiClient.fetchData(
            from: "https://35dee773a9ec441e9f38d5fc249406ce.api.mockbin.io",
            responseType: Portfolio.self
        ) { result in
            switch result {
            case .success(let response):
                self.portfolio = response
                
            case .failure(let error):
                print("Error:", error)
                
            }
        }
    }
    
    func getTotalPnL() -> Double {
        return self.portfolio?.data.totalPNL ?? 00
    }
    
    func getTotalInvestment() -> Double {
        return self.portfolio?.data.totalInvestment ?? 00
    }
    
    func getCurrent() -> Double {
        return self.portfolio?.data.currentValue ?? 00
    }
    
    // Returns the list of share symbols in the portfolio
    var shareSymbols: [String] {
        return portfolio?.data.userHolding.map { $0.symbol } ?? []
    }
    
    func getTodayPnL() -> Double {
        return self.portfolio?.data.todaysPNL ?? 00
    }
}
