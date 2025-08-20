//
//  GoodsDetailLogViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit


class GoodsDetailLogViewCell: UICollectionViewCell, Reusable {

    var model: RemoteLogModel? {
        didSet {
            guard let model else { return }
            timeView.leftText = model.businessName
            timeView.rightText = model.operTime
            nameView.rightText = model.operName
            detailLabel.text = model.operMsg
            arrowView.isHidden = model.jumpType == nil
        }
    }
 
    private lazy var timeView: PairRepulsionLabel = {
        let view = PairRepulsionLabel.uniquePari(leftFont: .medium(14), leftColor: .t11, rightFont: .regular(14), rightColor: .t11)
        view.mk.setBottomLine(color: .lineae, left: 12, right: 12)
        return view
    }()
    
    
    private lazy var nameView: PairRepulsionLabel = {
        let view = PairRepulsionLabel.uniquePari(leftFont: .regular(14), leftColor: .t99, rightFont: .regular(14), rightColor: .t11)
        view.leftText = "操作人"
        view.mk.setBottomLine(color: .lineae, left: 12, right: 12)
        return view
    }()

    private lazy var detailLabel: EdgeInsetLabel = {
        let label = EdgeInsetLabel(font: .regular(14), textColor: .t7f)
        label.textInsets = UIEdgeInsets(top: 12, left: 8, bottom: 12, right: 16)
        label.numberOfLines = 0
        label.backgroundColor = .lineae
        label.layer.cornerRadius = 6
        label.layer.masksToBounds = true
        label.addSubview(arrowView)
        arrowView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-4)
        }
        label.mk.addTapGesture {[weak self] _ in
            self?.handleJump()
        }
        return label
    }()
    
    private lazy var arrowView: UIImageView = {
        let view = UIImageView()
        view.image = UIImage(named: "filter_more_arrow")
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    static func cellHeight(_ model: RemoteLogModel) -> CGFloat {
        let baseHeight: CGFloat = 52*2 + 24
        let detailHeight = model.operMsg.textHeight(.regular(14), maxWidth: ScreenHelper.minLength-64-8)
        return baseHeight+detailHeight
    }
}

private extension GoodsDetailLogViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 6
        
        contentView.addSubview(timeView)
        contentView.addSubview(detailLabel)
        contentView.addSubview(nameView)

        timeView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(52)
        }
        
        detailLabel.snp.makeConstraints { make in
            make.top.equalTo(timeView.snp.bottom)
            make.left.right.equalToSuperview().inset(12)
        }
        
        nameView.snp.makeConstraints { make in
            make.top.equalTo(detailLabel.snp.bottom)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(52)
            make.bottom.equalTo(0)
        }

    }
    
    func handleJump() {
        guard let jumpType = model?.jumpType else { return }
        switch jumpType {
        case .order:
            guard let ordeId = model?.orderId else { return }
            SceneManager.orderDetail(ordeId)
        case .book:
            guard let ordeId = model?.orderId else { return }
            SceneManager.bookDetail(ordeId)
        }
    }
}
