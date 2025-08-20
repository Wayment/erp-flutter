//
//  GoodsImportItemTextView.swift
//  ERP
//
//  Created by wyman on 2025/1/20.
//

import UIKit
import MarkhorKit



class GoodsImportItemTextView: GoodsImportItemBaseView {
    
    lazy var textField: LimitTextField = {
        let view = LimitTextField()
        view.font = .regular(14)
        view.textColor = .t18
        view.textAlignment = .right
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

private extension GoodsImportItemTextView {
    func setupUI() {
        addSubview(textField)
        textField.snp.makeConstraints { make in
            make.right.equalTo(-16)
            make.top.bottom.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength*0.6)
        }
    }
}
