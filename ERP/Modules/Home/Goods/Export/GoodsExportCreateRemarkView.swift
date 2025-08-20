//
//  GoodsExportCreateRemarkView.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit

class GoodsExportCreateRemarkView: UIView {
    
    private lazy var headerView: GoodsExportCreateTitleView = {
        let view = GoodsExportCreateTitleView()
        view.titleLabel.text = "备注信息"
        return view
    }()
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .tcc, text: "0/\(textView.maxCount)")
        return label
    }()
    
    lazy var textView: LimitTextView = {
        let view = LimitTextView()
        view.maxCount = 200
        view.placeholder = "请填写备注信息200字以内"
        view.textCountChangeStringBlock = {[weak self] str in
            self?.countLabel.text = str
        }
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

private extension GoodsExportCreateRemarkView {
    func setupUI() {
        backgroundColor = .white
        mk.setTopLine(color: .mainBackground, height: 10)
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 174))
        
        addSubview(headerView)
        addSubview(textView)
        headerView.snp.makeConstraints { make in
            make.top.equalTo(10)
            make.left.equalToSuperview()
        }
        textView.snp.makeConstraints { make in
            make.top.equalTo(65)
            make.left.right.equalToSuperview().inset(12)
            make.bottom.equalTo(-12)
        }
        
        headerView.addSubview(countLabel)
        countLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
}
