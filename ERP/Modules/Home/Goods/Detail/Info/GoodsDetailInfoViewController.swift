//
//  GoodsDetailInfoViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit
import JXPagingView

enum GoodsDetailInfoCellType: Int {
    case relation
    case detail
    case remark
    case photo
    case extra
}

class GoodsDetailInfoViewController: BaseViewController {
    
    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            dataList = [.relation, .detail]
            if !model.remark.isEmpty {
                dataList.append(.remark)
            }
            dataList.append(.photo)
            dataList.append(.extra)
            collectionView.reloadData()
        }
    }
    
    private var infoDetailTagHeight: CGFloat = 100
    private var photoCellHeight: CGFloat = 76 + 12

    
    private var dataList: [GoodsDetailInfoCellType] = [.relation, .detail]
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 10
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: ScreenHelper.bounds, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.contentInset = UIEdgeInsets(top: 12, left: 0, bottom: 12, right: 0)
        collectionView.rd.register(reusableCell: GoodsDetailInfoRelationViewCell.self)
        collectionView.rd.register(reusableCell: GoodsDetailInfoDetailViewCell.self)
        collectionView.rd.register(reusableCell: GoodsDetailInfoRemarkViewCell.self)
        collectionView.rd.register(reusableCell: GoodsDetailInfoPhotoViewCell.self)
        collectionView.rd.register(reusableCell: GoodsDetailInfoExtraViewCell.self)

        return collectionView
    }()
    
    private var listViewDidScrollCallback: ((UIScrollView) -> ())?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        collectionView.reloadData()
    }

}

private extension GoodsDetailInfoViewController {
    func setupUI() {
        view.addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    func setupBind() {
    
    }
}

extension GoodsDetailInfoViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let type = dataList[indexPath.row]
        switch type {
        case .relation:
            let cell: GoodsDetailInfoRelationViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.model = model
            return cell
        case .detail:
            let cell: GoodsDetailInfoDetailViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.tagsUpdateHeightBlock = {[weak self] tagsHeight in
                self?.infoDetailTagHeight = tagsHeight
                self?.collectionView.reloadData()
            }
            cell.model = model
            return cell
        case .remark:
            let cell: GoodsDetailInfoRemarkViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.model = model
            return cell
        case .photo:
            let cell: GoodsDetailInfoPhotoViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.updatePhotoHeightBlock = {[weak self] height in
                self?.photoCellHeight = height
                self?.collectionView.reloadData()
            }
            cell.model = model
            return cell
        case .extra:
            let cell: GoodsDetailInfoExtraViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.model = model
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let type = dataList[indexPath.row]
        var itemHeight: CGFloat = 44
        switch type {
        case .relation:
            itemHeight = GoodsDetailInfoRelationViewCell.cellHeight()
        case .detail:
            itemHeight = GoodsDetailInfoDetailViewCell.cellHeight(tagHeight: infoDetailTagHeight, model: model)
        case .remark:
            itemHeight = GoodsDetailInfoRemarkViewCell.cellHeight(model)
        case .photo:
            itemHeight = photoCellHeight
        case .extra:
            itemHeight = GoodsDetailInfoExtraViewCell.cellHeight(model: model)
        }
        return CGSize(width: collectionView.mk.fullWidth, height: itemHeight)
    }
}

extension GoodsDetailInfoViewController: JXPagingViewListViewDelegate, UIScrollViewDelegate {
    func listView() -> UIView {
        return view
    }
    
    func listScrollView() -> UIScrollView {
        return collectionView
    }
    
    func listViewDidScrollCallback(callback: @escaping (UIScrollView) -> ()) {
        listViewDidScrollCallback = callback
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        listViewDidScrollCallback?(scrollView)
    }
}
