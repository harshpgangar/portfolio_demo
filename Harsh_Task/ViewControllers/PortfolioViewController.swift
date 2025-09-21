//
//  PortfolioViewController.swift
//  Harsh_Task
//
//  Created by Harsh Gangar on 23/08/25.
//

import UIKit

class PortfolioViewController: UIViewController {
    
    private var viewmodel : PortfolioViewModel!
    private let footerView = FooterView()
    private var pnlView : PnLView!


    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        initializeViewModel()
//        setupFooterView()
        setupPnLView()

        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    func initializeViewModel() {
        self.viewmodel = PortfolioViewModel()
        DispatchQueue.main.async {
            self.viewmodel.getPorfolioValue()
        }
        
        self.viewmodel.onPortfolioUpdate = { [weak self] in
            DispatchQueue.main.async {
                self?.setupPnLView()
            }
        }

    }
    
    private func setupPnLView() {
        let sampleRows = [
            KeyValueData(key: "Current Value", value: "\(viewmodel.getCurrent())"),
            KeyValueData(key: "Total Investment ", value: "\(viewmodel.getTotalInvestment())"),
            KeyValueData(key: "Today's Profit & Loss", value: "\(viewmodel.getTodayPnL())"),
            KeyValueData(key: "Profit & Loss", value: "\(viewmodel.getTotalPnL())", isAlwaysVisible: true),
        ]

        // Create expandable view
        pnlView = PnLView()
        pnlView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pnlView)
        
        NSLayoutConstraint.activate([
            pnlView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            pnlView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
            pnlView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: 0)
        ])
        pnlView.configure(with: sampleRows)
    }
    
    private func setupFooterView() {
        view.addSubview(footerView)
        NSLayoutConstraint.activate([
            // Footer view constraints
            footerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            footerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            footerView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            footerView.heightAnchor.constraint(equalToConstant: 10),
        ])
    }


    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}


// MARK: - SwiftUI Preview Support
#if DEBUG && canImport(SwiftUI)
import SwiftUI

@available(iOS 13.0, *)
struct PortfolioViewControllerPreview: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> PortfolioViewController {
        return PortfolioViewController()
    }
    
    func updateUIViewController(_ uiViewController: PortfolioViewController, context: Context) {}
}

@available(iOS 13.0, *)
struct PortfolioView_Previews: PreviewProvider {
    static var previews: some View {
        PortfolioViewControllerPreview()
            .ignoresSafeArea()
    }
}
#endif
