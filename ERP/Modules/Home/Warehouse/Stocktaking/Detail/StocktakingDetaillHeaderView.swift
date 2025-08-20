//
//  StocktakingDetaillHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/2/19.
//

import UIKit
import MarkhorKit
import RxRelay

class StocktakingDetaillHeaderView: UIView {
    
    public let selectTaskStatusRelay = PublishRelay<StocktakingTaskStatus>()
    
    var model: StocktakingRecordModel? {
        didSet {
            guard let model else { return }
            shouldItemView.amountLabel.text = "\(model.shouldNum)"
            actualItemView.amountLabel.text = "\(model.actualNum)"
            waitItemView.amountLabel.text = "\(model.waitNum)"
            profitItemView.amountLabel.text = "\(model.profitNum)"
            loseItemView.amountLabel.text = "\(model.loseNum)"
            
            if model.status == .begin {
                stackView.layer.contents = beginBackImage.cgImage
            } else {
                stackView.layer.contents = nil
            }
            stackView.arrangedSubviews.forEach { view in
                if let itemView = view as? StocktakingDetaillHeaderItemView {
                    itemView.isEnd = model.status == .end
                }
            }
        }
    }
    
    private lazy var beginBackImage: UIImage = {
        let imageSize = CGSize(width: ScreenHelper.minLength-24, height: 64)
        return UIImage.gradientImage(size: imageSize,
                                     colors: [.hex(0x4D8EFF), .hex(0x4D90FE)],
                                     cornerRadius: 8,
                                     startPoint: CGPoint(x: 0, y: 0),
                                     endPoint: CGPoint(x: 1, y: 1)) ?? UIImage()
    }()
    
    func diagonalGradientImage(size: CGSize,
                               colors: [UIColor],
                               cornerRadius: CGFloat = 0,
                               locations: [NSNumber]? = nil
    ) -> UIImage? {
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = CGRect(origin: .zero, size: size)
        gradientLayer.colors = colors.map { $0.cgColor }
        gradientLayer.locations = locations
        gradientLayer.cornerRadius = cornerRadius
        
        // 设置对角线方向：左上 -> 右下
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)

        // 渲染成 UIImage
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        guard let context = UIGraphicsGetCurrentContext() else { return nil }
        gradientLayer.render(in: context)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return image
    }
    
    private lazy var shouldItemView: StocktakingDetaillHeaderItemView = {
        let view = StocktakingDetaillHeaderItemView(itemStatus: .should)
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectStatus(.should)
        }
        return view
    }()
    
    private lazy var actualItemView: StocktakingDetaillHeaderItemView = {
        let view = StocktakingDetaillHeaderItemView(itemStatus: .actual)
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectStatus(.actual)
        }
        return view
    }()
    
    private lazy var waitItemView: StocktakingDetaillHeaderItemView = {
        let view = StocktakingDetaillHeaderItemView(itemStatus: .wait)
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectStatus(.wait)
        }
        return view
    }()
    
    private lazy var profitItemView: StocktakingDetaillHeaderItemView = {
        let view = StocktakingDetaillHeaderItemView(itemStatus: .profit)
        view.amountLabel.textColor = .theme
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectStatus(.profit)
        }
        return view
    }()
    
    private lazy var loseItemView: StocktakingDetaillHeaderItemView = {
        let view = StocktakingDetaillHeaderItemView(itemStatus: .lose)
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectStatus(.lose)
        }
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFillStack()
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        handleSelectStatus(.should)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension StocktakingDetaillHeaderView {
    func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 8
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        stackView.addArrangedSubview(shouldItemView)
        stackView.addArrangedSubview(actualItemView)
        stackView.addArrangedSubview(waitItemView)
        stackView.addArrangedSubview(profitItemView)
        stackView.addArrangedSubview(loseItemView)
    }
    
    func handleSelectStatus(_ status: StocktakingTaskStatus) {
        selectTaskStatusRelay.accept(status)

        shouldItemView.isCustomSelected = status == .should
        actualItemView.isCustomSelected = status == .actual
        waitItemView.isCustomSelected = status == .wait
        profitItemView.isCustomSelected = status == .profit
        loseItemView.isCustomSelected = status == .lose
    }
}



class StocktakingDetaillHeaderItemView: UIView {

    var isEnd: Bool = false {
        didSet {
            if isEnd {
                switch itemStatus {
//                case .profit:
//                    normalAmountTextColor = .theme
//                case .lose:
//                    normalAmountTextColor = .mainRed
                default:
                    normalAmountTextColor = .t11
                }
                normalTitleTextColor = .t11
                selectedAmountTextColor = .theme
                selectedTitleTextColor = .theme
            } else {
                normalAmountTextColor = .hex(0xFFFFFF, alpha: 0.5)
                normalTitleTextColor = .hex(0xFFFFFF, alpha: 0.5)
                selectedAmountTextColor = .hex(0xFFFFFF)
                selectedTitleTextColor = .hex(0xFFFFFF)
            }
            amountLabel.textColor = isCustomSelected ? selectedAmountTextColor : normalAmountTextColor
            titleLabel.textColor = isCustomSelected ? selectedTitleTextColor : normalTitleTextColor
        }
    }
    
    var isCustomSelected: Bool = false {
        didSet {
            amountLabel.textColor = isCustomSelected ? selectedAmountTextColor : normalAmountTextColor
            titleLabel.textColor = isCustomSelected ? selectedTitleTextColor : normalTitleTextColor
        }
    }
    
    let itemStatus: StocktakingTaskStatus
    
    private var normalAmountTextColor: UIColor = .t11
    private var normalTitleTextColor: UIColor = .t11
    private var selectedAmountTextColor: UIColor = .t11
    private var selectedTitleTextColor: UIColor = .t11

    lazy var amountLabel: UILabel = {
        let label = UILabel(font: .semibold(16), textColor: .t11, text: "0")
        return label
    }()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        return label
    }()
    
    lazy var segmentView: UIView = {
        let view = UIView()
        view.backgroundColor = .hex(0xFFFFFF, alpha: 0.3)
        return view
    }()
    
    init(itemStatus: StocktakingTaskStatus) {
        self.itemStatus = itemStatus
        super.init(frame: .zero)
        addSubview(amountLabel)
        addSubview(titleLabel)
        addSubview(segmentView)
        amountLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(12)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(-12)
        }
        segmentView.snp.makeConstraints { make in
            make.left.equalTo(0)
            make.width.equalTo(1)
            make.top.bottom.equalToSuperview().inset(18)
        }
        
        switch itemStatus {
        case .should:
            segmentView.isHidden = true
            titleLabel.text = "应盘"
        case .actual:
            titleLabel.text = "已盘"
        case .wait:
            titleLabel.text = "未盘"
        case .profit:
            titleLabel.text = "盈"
        case .lose:
            titleLabel.text = "亏"
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }


}
