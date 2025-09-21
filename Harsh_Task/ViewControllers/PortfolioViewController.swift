//
//  PortfolioViewController.swift
//  Harsh_Task
//
//  Created by Harsh Gangar on 23/08/25.
//

import UIKit

class PortfolioViewController: UIViewController {

    private var viewmodel: PortfolioViewModel!
    private var pnlView: PnLView!

    // TableView for portfolio
    private let portfolioTableView = UITableView()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        initializeViewModel()
        setupPnLView()
        setupPortfolioTableView()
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
                self?.portfolioTableView.reloadData()
            }
        }
    }

    private func setupPnLView() {
        let footerRows = [
            KeyValueData(
                key: "Current Value",
                value: viewmodel.getCurrent()),
            KeyValueData(
                key: "Total Investment ",
                value: viewmodel.getTotalInvestment()),
            KeyValueData(
                key: "Today's Profit & Loss",
                value: viewmodel.getTodayPnL(),
                isPnL: true),
            KeyValueData(
                key: "Profit & Loss",
                value: viewmodel.getTotalPnL(),
                isAlwaysVisible: true),
        ]

        // Create expandable view
        pnlView = PnLView()
        pnlView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pnlView)

        NSLayoutConstraint.activate([
            pnlView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor, constant: 0),
            pnlView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: 0),
            pnlView.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: 0),
        ])
        pnlView.configure(with: footerRows)
    }
    // MARK: - TableView Setup
    private func setupPortfolioTableView() {
        portfolioTableView.translatesAutoresizingMaskIntoConstraints = false
        portfolioTableView.dataSource = self
        portfolioTableView.delegate = self
        portfolioTableView.register(
            PortfolioTableViewCell.self,
            forCellReuseIdentifier: PortfolioTableViewCell.identifier)
        view.addSubview(portfolioTableView)
        NSLayoutConstraint.activate([
            portfolioTableView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor),
            portfolioTableView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor),
            portfolioTableView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor),
            portfolioTableView.bottomAnchor.constraint(
                equalTo: pnlView?.topAnchor ?? view.bottomAnchor),
        ])
    }
}

// MARK: - UITableViewDataSource, UITableViewDelegate
extension PortfolioViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)
        -> Int
    {
        return viewmodel?.portfolio?.data.userHolding.count ?? 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell
    {
        guard
            let cell = tableView.dequeueReusableCell(
                withIdentifier: PortfolioTableViewCell.identifier,
                for: indexPath) as? PortfolioTableViewCell
        else {
            return UITableViewCell()
        }
        if let data = viewmodel.portfolio?.data.userHolding[indexPath.row] {
            cell.configure(with: data)

        } else {
            print("No data available for row \(indexPath.row)")
        }
        return cell
    }
}

// MARK: - SwiftUI Preview Support
#if DEBUG && canImport(SwiftUI)
    import SwiftUI

    @available(iOS 13.0, *)
    struct PortfolioViewControllerPreview: UIViewControllerRepresentable {
        func makeUIViewController(context: Context) -> PortfolioViewController {
            return PortfolioViewController()
        }

        func updateUIViewController(
            _ uiViewController: PortfolioViewController, context: Context
        ) {}
    }

    @available(iOS 13.0, *)
    struct PortfolioView_Previews: PreviewProvider {
        static var previews: some View {
            PortfolioViewControllerPreview()
                .ignoresSafeArea()
        }
    }
#endif
