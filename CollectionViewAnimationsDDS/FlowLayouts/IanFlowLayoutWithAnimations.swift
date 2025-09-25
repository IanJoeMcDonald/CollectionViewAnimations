//
//  IanFlowLayoutWithAnimations.swift
//  CollectionViewAnimationsDDS
//
//  Created by Ian McDonald on 24/09/25.
//

import UIKit

class IanFlowLayoutWithAnimations: UICollectionViewFlowLayout {

    // MARK: - Initializers
    private func commonInit() {
        itemSize = CGSize(width: 50, height: 50)
        minimumLineSpacing = 16
        sectionInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
    }

    override init() {
        super.init()
        commonInit()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }

    // MARK: - Layout overrides
    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]? {
        guard let attrs = super.layoutAttributesForElements(in: rect) else {
            return nil
        }

        return attrs
    }

    override func initialLayoutAttributesForAppearingItem(at itemIndexPath: IndexPath) -> UICollectionViewLayoutAttributes? {
        print("Initial Attributes Method called for \(itemIndexPath)")
        guard let attributes = layoutAttributesForItem(at: itemIndexPath) else {
            print("Unable to get initial attributes for \(itemIndexPath)")
            return nil
        }

        print("Initial Attributes for \(itemIndexPath): \(attributes)")
        let initialFrame = attributes.frame
        attributes.transform = CGAffineTransform(scaleX: 0.1, y: 1)
        let newWidth = attributes.frame.width
        let newX = initialFrame.origin.x + (newWidth / 2)
        let newCenter = CGPoint(x: newX, y: attributes.center.y)
        attributes.center = newCenter
        print("Final Attributes for \(itemIndexPath): \(attributes)")

        return attributes
    }

    override func finalLayoutAttributesForDisappearingItem(at itemIndexPath: IndexPath) -> UICollectionViewLayoutAttributes? {
        print("Final Attributes Method called for \(itemIndexPath)")
        guard let attributes = layoutAttributesForItem(at: itemIndexPath) else {
            print("Unable to get final attributes for \(itemIndexPath)")
            return nil
        }

        print("Initial Attributes for \(itemIndexPath): \(attributes)")

        attributes.transform = CGAffineTransform(scaleX: 0.1, y: 0.1).rotated(by: .pi/4)
        if let collectionView {
            attributes.center = CGPoint(x: collectionView.bounds.midX, y: collectionView.bounds.midY)
        }

        print("Final Attributes for \(itemIndexPath): \(attributes)")
        return attributes
    }
}
