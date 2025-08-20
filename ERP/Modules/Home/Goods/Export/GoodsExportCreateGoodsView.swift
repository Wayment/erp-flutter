//
//  GoodsExportCreateGoodsView.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit

class GoodsExportCreateGoodsView: UIView {
    
    var updateGoodsHeightBlock: ((_ height: CGFloat) -> ())?
    var updateGoodsPriceBlock: ((_ amount: Int, _ price: Double) -> ())?

    var dataList: [GoodsExportCreateGoodsItemModel] = []
    
    /// 预定的数据
    var reserveModel: ReservationModel? {
        didSet {
            guard let reserveModel else { return }
            let item = GoodsExportCreateGoodsItemModel(reserveModel: reserveModel)
            addItem([item])
        }
    }
    /// 订单修改数据
    var orderModel: OrderModel? {
        didSet {
            guard let orderModel else { return }
            var items: [GoodsExportCreateGoodsItemModel] = []
            for goods in orderModel.erpOrderLineList {
                let item = GoodsExportCreateGoodsItemModel(orderGoods: goods)
                items.append(item)
            }
            addItem(items)
            addButton.isHidden = true
        }
    }
    
    private lazy var headerView: GoodsExportCreateTitleView = {
        let view = GoodsExportCreateTitleView()
        view.titleLabel.text = "售单商品"
        return view
    }()
    
    private lazy var addButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("添加商品", for: .normal)
        btn.setTitleColor(.theme, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "export_goods_add"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 4)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: 0, bottom: -8, right: 0)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handlAddGoods()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var bottomLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .horizontal
        flowLayout.itemSize = CGSize(width: ScreenHelper.minLength, height: 80)
        flowLayout.minimumLineSpacing = 0
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.isScrollEnabled = false
        collectionView.rd.register(reusableCell: GoodsExportCreateGoodsItemCell.self)
        
        return collectionView
    }()
    

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        updateTotal(0, price: 0)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func addGoods(_ goodsList: [GoodsModel]) {
        let modelList = goodsList.map({ GoodsExportCreateGoodsItemModel(goods: $0) })
        addItem(modelList)
    }
    
    func addItem(_ items: [GoodsExportCreateGoodsItemModel]) {
        dataList.append(contentsOf: items)
        calueTotalHeight()
        calueTotalPrice()
    }
    
}

private extension GoodsExportCreateGoodsView {
    func setupUI() {
        backgroundColor = .white
        mk.setTopLine(color: .mainBackground, height: 10)
        mk.setBottomLine(color: .lineae, bottom: 51)
        
        addSubview(headerView)
        addSubview(bottomLabel)
        addSubview(collectionView)
        headerView.snp.makeConstraints { make in
            make.top.equalTo(10)
            make.left.equalToSuperview()
        }
        bottomLabel.snp.makeConstraints { make in
            make.bottom.equalTo(-16)
            make.right.equalTo(-16)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(54)
            make.left.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength)
            make.bottom.equalTo(-52)
            make.height.equalTo(0)
        }
        
        headerView.addSubview(addButton)
        addButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
    
    func handlAddGoods() {
        let vc = GoodsExportAddSheetController()
        vc.customBottomShow()
        vc.confirmAddFromScanBlock = {[weak self] isScan in
            if isScan {
                self?.addGoodsFromScan()
            } else {
                self?.addGoodsFromList()
            }
        }
    }
    
    func addGoodsFromList() {
        let ids = dataList.map({ $0.goods.erpProductId })
        SceneManager.multiChoiceGoods(defaultIds: ids, isOnlyOn: true) { goodsList in
            let lastIdsSet = Set(ids)
            let newList = goodsList.filter({ !lastIdsSet.contains($0.erpProductId) })
            self.addGoods(newList)
        }
    }
    
    func addGoodsFromScan() {
        SceneManager.qrCodeScanGoods { goods in
            self.addGoods([goods])
        }
    }
    
    
    func calueTotalHeight() {
        let height: CGFloat = 80*dataList.count.cgFloat
        collectionView.snp.updateConstraints { make in
            make.height.equalTo(height)
        }
        layoutIfNeeded()
        collectionView.reloadData()
        updateGoodsHeightBlock?(height)
    }
    
    func calueTotalPrice() {
        var totalPrice: Double = 0
        var totalAmount: Int = 0
        dataList.forEach { model in
            totalAmount += model.amount
            let inputPrice = fmax(model.inputPrice, 0)
            totalPrice += inputPrice * model.amount.double
        }
        updateTotal(totalAmount, price: totalPrice)
    }
    
    func updateTotal(_ amount: Int, price: Double) {
        updateGoodsPriceBlock?(amount, price)
        let attr1 = NSAttributedString(string: "共", font: .regular(14), textColor: .t11)
        let attr2 = NSAttributedString(string: "\(amount)", font: .medium(14), textColor: .t11)
        let attr3 = NSAttributedString(string: "件商品，总金额：", font: .regular(14), textColor: .t11)
        let attr4 = NSAttributedString(string: "¥", font: .regular(12), textColor: .t11)
        let attr5 = NSAttributedString(string: price.dollorString(), font: .medium(18), textColor: .t11)
        bottomLabel.attributedText = attr1+attr2+attr3+attr4+attr5
    }
    
    
    func doDelete(_ indexPath: IndexPath) {
        dataList.remove(at: indexPath.item)
        collectionView.reloadData()
        calueTotalHeight()
        calueTotalPrice()
    }
    
    func handleCountChange(_ indexPath: IndexPath, count: Int) {
        guard count > 0 else {
            doDelete(indexPath)
            return
        }
        dataList[indexPath.item].amount = count
        calueTotalPrice()
    }
    
    func handlePriceChange(_ indexPath: IndexPath, price: Double) {
        dataList[indexPath.item].inputPrice = price
        calueTotalPrice()
    }
    
}

extension GoodsExportCreateGoodsView: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: GoodsExportCreateGoodsItemCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        cell.countChangeBlock = {[weak self] count in
            self?.handleCountChange(indexPath, count: count)
        }
        cell.priceChangeBlock = {[weak self] price in
            self?.handlePriceChange(indexPath, price: price)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
}
