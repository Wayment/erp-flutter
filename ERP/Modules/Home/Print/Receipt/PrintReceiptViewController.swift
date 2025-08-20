//
//  PrintReceiptViewController.swift
//  ERP
//
//  Created by wyman on 2025/4/15.
//

import UIKit
import MarkhorKit
import RxSwift

class PrintReceiptViewController: BaseViewController {
    
    private static let disposeBag = DisposeBag()
    private let order: OrderModel
    
    init(order: OrderModel) {
        self.order = order
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }
    
    static func print(_ order: OrderModel) {
        ToastManager.showLoading()
        APIPrint.orderDetail(order.erpOrderId).subscribe { detail in
            Self.print(detail)
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: disposeBag)
    }
    
    static func print(_ detail: OrderPrintModel) {
        let printVC = UIPrintInteractionController.shared
        let info = UIPrintInfo.printInfo()
        info.outputType = .general
        printVC.printInfo = info
        let preview = PrintReceiptPreviewView.fullView(detail)
        MKMainAsync(after: 0.25) {
            ToastManager.hideLoading()
            printVC.printingItem = preview.mk.pagedPDFData()
            printVC.present(animated: true)
        }
    }

}

private extension PrintReceiptViewController {
    func setupUI() {
        title = "打印"
    }
    
    func setupBind() {
        
    }
    
}
