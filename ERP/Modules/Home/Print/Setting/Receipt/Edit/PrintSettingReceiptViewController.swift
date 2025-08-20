//
//  PrintSettingReceiptViewController.swift
//  ERP
//
//  Created by wyman on 2025/3/22.
//

import UIKit
import MarkhorKit
import JXPagingView

class PrintSettingReceiptViewController: BaseViewController {
    
    private var listViewDidScrollCallback: ((UIScrollView) -> ())?
    
    private lazy var contentView: PrintSettingReceiptContentView = {
        let view = PrintSettingReceiptContentView(frame: ScreenHelper.bounds)
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        guard isFirstDidAppear else { return }
        loadData()
    }

}

private extension PrintSettingReceiptViewController {
    func setupUI() {
        view.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    func setupBind() {
    
    }
    
    func loadData() {
        APIPrint.receiptDetail().subscribe {[weak self] model in
            self?.contentView.model = model
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
}

extension PrintSettingReceiptViewController: JXPagingViewListViewDelegate, UIScrollViewDelegate {
    func listView() -> UIView {
        return view
    }
    
    func listScrollView() -> UIScrollView {
        return UIScrollView()
    }
    
    func listViewDidScrollCallback(callback: @escaping (UIScrollView) -> ()) {
        listViewDidScrollCallback = callback
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        listViewDidScrollCallback?(scrollView)
    }
}
