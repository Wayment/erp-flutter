//
//  CollectionViewAlignLeftFlowLayout.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation


extension UICollectionViewLayoutAttributes {
    func alignLeftFrameWithSectionInset(_ sectionInset: UIEdgeInsets) {
        var frame = self.frame
        frame.origin.x = sectionInset.left
        self.frame = frame
    }
}

class CollectionViewAlignLeftFlowLayout: UICollectionViewFlowLayout {
    
    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]? {
        let originalAttributes = super.layoutAttributesForElements(in: rect)
        var updatedAttributes = originalAttributes
        for attributes in originalAttributes! {
            if attributes.representedElementKind == nil {
                let index = updatedAttributes!.firstIndex(of: attributes)
                if let i = index {
                    updatedAttributes![i] = self.layoutAttributesForItem(at: attributes.indexPath)!
                }
            }
        }
        
        return updatedAttributes
    }
    
    override func layoutAttributesForItem(at indexPath: IndexPath) -> UICollectionViewLayoutAttributes? {
        
        let currentItemAttributes = super.layoutAttributesForItem(at: indexPath)
        let sectionInset = evaluatedSectionInsetForItem(at: indexPath.section)
        
        let isFirstItemInSection = indexPath.item == 0
        let layoutWidth = collectionView!.frame.size.width - sectionInset.left - sectionInset.right
        
        if isFirstItemInSection == true {
            currentItemAttributes!.alignLeftFrameWithSectionInset(sectionInset)
            return currentItemAttributes
        }
        
        let previousIndexPath = IndexPath(item: indexPath.item - 1, section: indexPath.section)
        let previousFrame = layoutAttributesForItem(at: previousIndexPath)!.frame
        let previousFrameRightPoint = previousFrame.origin.x + previousFrame.size.width
        let currentFrame = currentItemAttributes!.frame
        let strecthedCurrentFrame = CGRect(x: sectionInset.left, y: currentFrame.origin.y, width: layoutWidth, height: currentFrame.size.height)
        
        let isFirstItemInRow = !previousFrame.intersects(strecthedCurrentFrame)
        if isFirstItemInRow == true {
            currentItemAttributes!.alignLeftFrameWithSectionInset(sectionInset)
            return currentItemAttributes
        }
        
        var frame = currentItemAttributes!.frame
        frame.origin.x = previousFrameRightPoint + evaluatedMinimumInteritemSpacingForSection(at: indexPath.section)
        currentItemAttributes!.frame = frame
        return currentItemAttributes
    }
    
    func evaluatedMinimumInteritemSpacingForSection(at index: NSInteger) -> CGFloat {
        return 12
    }
    
    func evaluatedSectionInsetForItem(at index: NSInteger) -> UIEdgeInsets {
        return .zero
    }
    
}
