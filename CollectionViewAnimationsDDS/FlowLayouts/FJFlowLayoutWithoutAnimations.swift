//
//  FJFlowLayoutWithoutAnimations.swift
//  CollectionViewAnimationsDDS
//
//  Created by Ian McDonald on 24/09/25.
//

import UIKit

class FJFlowLayoutWithoutAnimations: UICollectionViewFlowLayout {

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
}
