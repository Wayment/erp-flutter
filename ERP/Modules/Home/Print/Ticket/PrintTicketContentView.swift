//
//  PrintTicketContentView.swift
//  ERP
//
//  Created by wyman on 2025/5/9.
//

import UIKit
import MarkhorKit

class PrintTicketContentView: AutoLayoutScrollView {
    
    var itemList: [GoodsPrintItemModel] = [] {
        didSet {
            preView.fillInfo(itemList)
            
            customLayoutScrollView()
        }
    }
    
    private lazy var preView: PrintTicketPreviewView = {
        let view = PrintTicketPreviewView()
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension PrintTicketContentView {
    func setupUI() {
        containView.addSubview(preView)
        preView.snp.makeConstraints { make in
            make.top.equalTo(26)
            make.centerX.equalToSuperview()
            make.bottom.equalTo(-ScreenHelper.safeBottomMargin-20)
        }
    }
}
