//
//  RefreshComponent.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import MJRefresh
import MarkhorKit

public class ERPRefreshHeader: MJRefreshHeader {
    
    private lazy var animationView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    private lazy var stateLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .ta9)
        return label
    }()
    
    private lazy var animationImageList: [UIImage] = []
    
    public override func prepare() {
        super.prepare()
        
        addSubview(stateLabel)
        addSubview(animationView)
        
        animationView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().offset(-8)
        }
        stateLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().offset(14)
        }
        
        if let gifURL = Bundle.main.url(forResource: "refresh_loading", withExtension: "gif"),
           let gifData = try? Data(contentsOf: gifURL),
           let images = extractRetinaImagesFromGIF(data: gifData) {
            animationImageList = images
        }
        
        animationView.image = animationImageList.first
        stateLabel.text = "下拉刷新"
    }
    
    public override var state: MJRefreshState {
        didSet {
            switch state {
            case .pulling:
                stateLabel.text = "松开刷新"
                animationView.image = animationImageList.first
            case .refreshing:
                stateLabel.text = "正在刷新"
                animationView.animationImages = animationImageList
                animationView.startAnimating()
            default:
                break
            }
        }
    }
    
    public override func endRefreshing() {
        super.endRefreshing()
        stateLabel.text = "刷新完成"
        let currentImage = animationView.layer.presentation()?.contents 
        animationView.stopAnimating()
        if let currentImage, CFGetTypeID(currentImage as CFTypeRef) == CGImage.typeID {
            animationView.image = UIImage(cgImage: currentImage as! CGImage)
        }
        MKMainAsync(after: slowAnimationDuration) {
            self.stateLabel.text = "下拉刷新"
            self.animationView.image = self.animationImageList.first
        }
    }
    
    func extractRetinaImagesFromGIF(data: Data, imageScale: CGFloat = 3.0) -> [UIImage]? {
        guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil }
        let count = CGImageSourceGetCount(source)
        var frames: [UIImage] = []
        for i in 0..<count {
            if let cgImage = CGImageSourceCreateImageAtIndex(source, i, nil) {
                let image = UIImage(cgImage: cgImage, scale: imageScale, orientation: .up)
                frames.append(image)
            }
        }
        return frames
    }

}

public class ERPRefreshFooter: MJRefreshAutoNormalFooter {
    
    public override func prepare() {
        super.prepare()
        
        self.setTitle("松手加载更多", for: .pulling)
        self.setTitle("上拉加载", for: .idle)
        self.setTitle("- 没有更多了 -", for: .noMoreData)
        
        self.stateLabel?.textColor = .hex(0x999999)
        self.stateLabel?.font = UIFont.regular(14)
    }
    
}
