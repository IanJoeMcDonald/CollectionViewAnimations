//
//  FJCollectionViewController.swift
//  CollectionViewAnimationsDDS
//
//  Created by Ian McDonald on 24/09/25.
//

import UIKit

class FJCollectionViewController: UICollectionViewController {

    var sections: [CollectionSection] = []
    var fjLayout: FJFlowLayoutWithAnimations!
    var noAnimationsLayout: FJFlowLayoutWithoutAnimations!
    var ianLayout: IanFlowLayoutWithAnimations!

    // MARK: - Initializers
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        let itemCounts = [13, 16, 14]

        sections = (0..<3).map {
            let items: [CollectionItem] = (0..<itemCounts[$0]).map { _ in
                CollectionItem()
            }

            return CollectionSection(items: items)
        }

        fjLayout = FJFlowLayoutWithAnimations()
        noAnimationsLayout = FJFlowLayoutWithoutAnimations()
        ianLayout = IanFlowLayoutWithAnimations()

        collectionView.collectionViewLayout = fjLayout

        let insertItem = UIBarButtonItem(barButtonSystemItem: .add,
                                         target: self,
                                         action: #selector(insertItem))
        let deleteItem = UIBarButtonItem(barButtonSystemItem: .trash,
                                         target: self,
                                         action: #selector(deleteItem))
        let animationsLayoutItem = UIBarButtonItem(barButtonSystemItem: .play,
                                               target: self,
                                               action: #selector(setFJFlowLayoutWithAnimations))

        let noAnimationsLayoutItem = UIBarButtonItem(barButtonSystemItem: .pause,
                                               target: self,
                                               action: #selector(setFJFlowLayoutWithoutAnimations))
        let ianAnimationsLayoutItem = UIBarButtonItem(barButtonSystemItem: .fastForward,
                                               target: self,
                                               action: #selector(setIanFlowLayout))

        let ddsItem = UIBarButtonItem(title: "DDS", style: .plain, target: self, action: #selector(goToIanController))


        navigationItem.rightBarButtonItems = [insertItem, deleteItem, animationsLayoutItem, noAnimationsLayoutItem, ianAnimationsLayoutItem, ddsItem]
    }

    // MARK: - Actions
    @objc func insertItem() {
        let randomSectionIndex = Int.random(in: 0..<sections.count)
        let randomSection = sections[randomSectionIndex]
        let itemCount = randomSection.items.count + 1
        let randomIndex = Int.random(in: 0..<itemCount)

        randomSection.items.insert(.init(), at: randomIndex)
        collectionView.insertItems(at: [IndexPath(item: randomIndex, section: randomSectionIndex)])
    }

    @objc func deleteItem() {
        let randomSectionIndex = Int.random(in: 0..<sections.count)
        let randomSection = sections[randomSectionIndex]

        if randomSection.items.count > 0 {
            let randomIndex = Int.random(in: 0..<randomSection.items.count)
            randomSection.items.remove(at: randomIndex)
            collectionView.deleteItems(at: [IndexPath(item: randomIndex, section: randomSectionIndex)])
        } else {
            let totalItems = sections.compactMap({$0.items.count}).reduce(0, +)
            if totalItems > 0 {
                deleteItem()
            }
        }
    }

    @objc func setFJFlowLayoutWithAnimations() {
        collectionView.setCollectionViewLayout(fjLayout, animated: true)
    }

    @objc func setFJFlowLayoutWithoutAnimations() {
        collectionView.setCollectionViewLayout(noAnimationsLayout, animated: true)
    }

    @objc func setIanFlowLayout() {
        collectionView.setCollectionViewLayout(ianLayout, animated: true)
    }

    @objc func goToIanController() {
        let viewController = IanViewController()
        navigationController?.pushViewController(viewController, animated: true)
    }

    // MARK: - Collection View Data Source
    override func numberOfSections(in collectionView: UICollectionView) -> Int {
        return sections.count
    }

    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return sections[section].items.count
    }

    override func collectionView(_ collectionView: UICollectionView,
                                 cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cellIdentifier = "SimpleCell"
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellIdentifier, for: indexPath)

        let itemCount = self.collectionView(collectionView, numberOfItemsInSection: indexPath.section)
        let colorValue = 1.0 - (CGFloat(indexPath.item + 1) / (2.0 * CGFloat(itemCount)))

        cell.backgroundColor = UIColor(
            red: indexPath.section == 0 ? colorValue : 0.0,
            green: indexPath.section == 1 ? colorValue : 0.0,
            blue: indexPath.section == 2 ? colorValue : 0.0,
            alpha: 1.0
        )

        return cell
    }
}
