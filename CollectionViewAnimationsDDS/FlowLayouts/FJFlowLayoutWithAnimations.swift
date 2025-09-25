//
//  FJFlowLayoutWithAnimations.swift
//  CollectionViewAnimationsDDS
//
//  Created by Ian McDonald on 24/09/25.
//

import UIKit

class FJFlowLayoutWithAnimations: UICollectionViewFlowLayout {

    private var previousSize: CGSize = .zero
    private var indexPathsToAnimate: [IndexPath] = []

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

    override func layoutAttributesForItem(at indexPath: IndexPath) -> UICollectionViewLayoutAttributes? {
        guard let attr = super.layoutAttributesForItem(at: indexPath) else {
            return nil
        }

        return attr
    }

    override func initialLayoutAttributesForAppearingItem(at itemIndexPath: IndexPath) -> UICollectionViewLayoutAttributes? {
        print("\(self) initial attr for \(itemIndexPath)")
        guard let attr = layoutAttributesForItem(at: itemIndexPath) else { return nil }

        if indexPathsToAnimate.contains(itemIndexPath) {
            attr.transform = CGAffineTransform(scaleX: 0.2, y: 0.2).rotated(by: .pi)
            if let collectionView = collectionView {
                attr.center = CGPoint(x: collectionView.bounds.midX, y: collectionView.bounds.maxY)
            }
            indexPathsToAnimate.removeAll { $0 == itemIndexPath }
        }
        return attr
    }

    override func finalLayoutAttributesForDisappearingItem(at itemIndexPath: IndexPath) -> UICollectionViewLayoutAttributes? {
        print("\(self) final attr for \(itemIndexPath)")
        guard let attr = layoutAttributesForItem(at: itemIndexPath) else { return nil }

        if indexPathsToAnimate.contains(itemIndexPath) {
            var flyUpTransform = CATransform3DIdentity
            flyUpTransform.m34 = 1.0 / -20000
            flyUpTransform = CATransform3DTranslate(flyUpTransform, 0, 0, 19500)

            attr.transform3D = flyUpTransform
            if let collectionView = collectionView {
                attr.center = collectionView.center
            }
            attr.alpha = 0.2
            attr.zIndex = 1

            indexPathsToAnimate.removeAll { $0 == itemIndexPath }
        } else {
            attr.alpha = 1.0
        }

        print("final \(attr)")
        return attr
    }

    override func prepare() {
        print("\(self) preparing layout")
        super.prepare()
        if let collectionView = collectionView {
            previousSize = collectionView.bounds.size
        }
    }

    override func prepare(forCollectionViewUpdates updateItems: [UICollectionViewUpdateItem]) {
        print("\(self) prepare for updated")
        super.prepare(forCollectionViewUpdates: updateItems)

        var indexPaths: [IndexPath] = []
        for updateItem in updateItems {
            switch updateItem.updateAction {
            case .insert:
                if let path = updateItem.indexPathAfterUpdate {
                    indexPaths.append(path)
                }
            case .delete:
                if let path = updateItem.indexPathBeforeUpdate {
                    indexPaths.append(path)
                }
            case .move:
                if let before = updateItem.indexPathBeforeUpdate {
                    indexPaths.append(before)
                }
                if let after = updateItem.indexPathAfterUpdate {
                    indexPaths.append(after)
                }
            default:
                print("unhandled case: \(updateItem)")
            }
        }
        indexPathsToAnimate = indexPaths
    }

    override func finalizeCollectionViewUpdates() {
        print("\(self) finalize updates")
        super.finalizeCollectionViewUpdates()
        indexPathsToAnimate.removeAll()
    }

    override func prepare(forAnimatedBoundsChange oldBounds: CGRect) {
        print("\(self) prepare animated bounds change")
        super.prepare(forAnimatedBoundsChange: oldBounds)
    }

    override func finalizeAnimatedBoundsChange() {
        print("\(self) finalize animated bounds change")
        super.finalizeAnimatedBoundsChange()
    }

    override func shouldInvalidateLayout(forBoundsChange newBounds: CGRect) -> Bool {
        if let collectionView = collectionView {
            let oldBounds = collectionView.bounds
            if oldBounds.size != newBounds.size {
                print("\(self) should invalidate layout")
                return true
            }
        }
        return false
    }
}
