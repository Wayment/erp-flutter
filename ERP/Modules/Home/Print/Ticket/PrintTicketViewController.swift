//
//  PrintTicketViewController.swift
//  ERP
//
//  Created by wyman on 2025/4/6.
//

import UIKit
import MarkhorKit

class PrintTicketViewController: BaseViewController {
    
    private let goodsId: Int
    
    private var itemList: [GoodsPrintItemModel] = []
        
    private lazy var topView: PrintTicketTopView = {
        let view = PrintTicketTopView()
        return view
    }()
    
    private lazy var contentView: PrintTicketContentView = {
        let view = PrintTicketContentView(frame: ScreenHelper.bounds)
        return view
    }()
    
    private lazy var confirmButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("打印", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.startPrint()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    init(goodsId: Int) {
        self.goodsId = goodsId
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadData()
        
        if let cachePrinter = WifiPrinterInfo.getCache() {
            topView.printerItem = cachePrinter
        }
    }
    
    static func printGoods(_ goodsId: Int) {
        let vc = PrintTicketViewController(goodsId: goodsId)
        UIViewController.mk.currentNavigation()?.pushViewController(vc, animated: true)
    }
    
}

private extension PrintTicketViewController {
    func setupUI() {
        title = "打印机选项"
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: confirmButton)
        
        view.addSubview(topView)
        view.addSubview(contentView)
        topView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.height.equalTo(110)
        }
        contentView.snp.makeConstraints { make in
            make.top.equalTo(topView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(0)
        }
    }

    func setupBind() {
    
    }
    
    func loadData() {
        APIPrint.goodsTicker(goodsId).subscribe {[weak self] list in
            self?.buidListData(list)
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func buidListData(_ list: [GoodsPrintItemModel]) {
        itemList = list
        contentView.itemList = list
    }
    
    func startPrint() {
        guard let printerItem = topView.printerItem else {
//            systemPrint()
            ToastManager.showText("请选择打印机")
            return
        }
        
        // 缓存上次打印机型
        WifiPrinterInfo.save(printerItem)
        
        guard let printerModel = printerItem.determinedModel?.printerModel else {
            ToastManager.showText("请选择正确的打印机")
            return
        }
        
        let count = topView.printCount
        let preview = PrintTicketPreviewView.printFullView(itemList)
        let pdfData = preview.mk.PDFData()
        let pafPath = MKFileManager.cachePath() + "/" + "ticket.pdf"
        MKFileManager.writeData(with: pdfData, filePath: pafPath)
        
        BrotherBRLMPrinterManager.shared.printPDF(pafPath.toFileUrl,
                                                  channel: printerItem.channelInfo,
                                                  printModel: printerModel,
                                                  count: count)
    }
    
    func systemPrint() {
        let printVC = UIPrintInteractionController.shared
        let preview = PrintTicketPreviewView.printFullView(itemList)
        let info = UIPrintInfo.printInfo()
        info.outputType = .general
        info.jobName = "测试打印"
        printVC.printInfo = info
        printVC.printingItem = preview.mk.PDFData()
        if #available(iOS 15.0, *) {
            printVC.showsPaperOrientation = false
        }
        printVC.showsNumberOfCopies = false
        printVC.showsPaperSelectionForLoadedPapers = false
        printVC.present(animated: true)
    }
}
