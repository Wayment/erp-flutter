//
//  ERPQRCodeScannerController.swift
//  ERP
//
//  Created by wyman on 2025/7/8.
//

import UIKit
import MarkhorKit

typealias ScanGoodsDidComplete = ((_ goods: GoodsModel) -> ())

extension ScanResultType {
    var pringId: String? {
        let splits = split(separator: ".")
        if splits.count >= 2 {
            if splits[0] == "PID" {
                return String(splits[1])
            } else if splits[0] == "HB" {
                return self
            }
        }
        return nil
    }
}


class ERPQRCodeScannerController: BaseViewController {
    
    /// 是否连续扫码
    var isKeep: Bool = false
    
    var scanGoodsDidComplete: ScanGoodsDidComplete?
    
    private var scanProductIdsSet: Set<String> = []

    private lazy var qrVC: QRCodeScannerController = {
        let vc = QRCodeScannerController()
        vc.scanDidComplete = {[weak self] result in
            self?.handleScanResult(result)
        }
        vc.isKeep = isKeep
        return vc
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

}

private extension ERPQRCodeScannerController {
    
    func setupUI() {
        erp.isHiddenNavigationBar = true
        addChild(qrVC)
        view.addSubview(qrVC.view)
        qrVC.view.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    func handleScanResult(_ result: ScanResultType) {
        DDLogDebug("ScanVideoResult: \(result)")
        if let pringId = result.pringId {
            handelScanGoods(pringId: pringId)
        } else {
            QRCodeScannerController.showNormalResult(result)
        }
    }
    
    func handelScanGoods(pringId: String) {
        guard !scanProductIdsSet.contains(pringId) else {
            qrVC.startScan()
            return
        }
        scanProductIdsSet.insert(pringId)
        APIGoods.pringDetail(pringId).subscribe {[weak self] goods in
            self?.handlAskGoodsSuccess(goods)
        } onFailure: {[weak self] err in
            self?.scanProductIdsSet.remove(pringId)
            ToastManager.showText(err.toastText)
            MKMainAsync(after: 2.0) {[weak self] in
                self?.qrVC.startScan()
            }
        }.disposed(by: rx.disposeBag)
    }
    
    func handlAskGoodsSuccess(_ goods: GoodsModel) {
        UIImpactFeedbackGenerator(style: .rigid).impactOccurred()
        guard isKeep else {
            UIViewController.mk.currentNavigation()?.popViewController(animated: false)
            qrVC.stopScan()
            scanGoodsDidComplete?(goods)
            return
        }
        ToastManager.showText("已添加\(goods.productName)(\(goods.storeProductCode))")
        qrVC.startScan()
        scanGoodsDidComplete?(goods)
    }
    
}
