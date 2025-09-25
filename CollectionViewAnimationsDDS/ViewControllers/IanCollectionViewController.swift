//
//  IanCollectionViewController.swift
//  CollectionViewAnimationsDDS
//
//  Created by Ian McDonald on 24/09/25.
//

import UIKit

@MainActor
class IanViewController: UIViewController {

    var sections: [Int] = []
    var sectionItems: [Int: [String]] = [:]
    var fjLayout: FJFlowLayoutWithAnimations!
    var noAnimationsLayout: FJFlowLayoutWithoutAnimations!
    var ianLayout: IanFlowLayoutWithAnimations!
    var dataSource: UICollectionViewDiffableDataSource<Int, String>?
    var collectionView: UICollectionView!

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
        sections = [0,1,2]
        sections.forEach {
            var array: [String] = []
            (0..<itemCounts[$0]).forEach { _ in
                array.append(UUID().uuidString)
            }
            sectionItems[$0] = array
        }

        fjLayout = FJFlowLayoutWithAnimations()
        noAnimationsLayout = FJFlowLayoutWithoutAnimations()
        ianLayout = IanFlowLayoutWithAnimations()

        collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: fjLayout)
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(collectionView)

        collectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "SimpleCell")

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

        navigationItem.rightBarButtonItems = [insertItem, deleteItem, animationsLayoutItem, noAnimationsLayoutItem, ianAnimationsLayoutItem]

        createDiffableDataSource()
        reloadDiffableData()
    }

    // MARK: - Actions
    @objc func insertItem() {
        let randomSection = Int.random(in: 0 ..< sections.count)
        var items = sectionItems[randomSection] ?? []
        let itemCount = items.count + 1
        let randomIndex = Int.random(in: 0 ..< itemCount)

        items.insert(UUID().uuidString, at: randomIndex)
        sectionItems[randomSection] = items
        reloadDiffableData()
    }

    @objc func deleteItem() {
        let randomSection = Int.random(in: 0 ..< sections.count)
        var items = sectionItems[randomSection] ?? []

        if items.count > 0 {
            let randomIndex = Int.random(in: 0 ..< items.count)
            items.remove(at: randomIndex)
            sectionItems[randomSection] = items
            reloadDiffableData()
        } else {
            let countArray: [Int] = sections.map {
                (sectionItems[$0] ?? []).count
            }

            let totalItems = countArray.reduce(0, +)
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

    // MARK: - Collection View Diffable Data Source
    func createDiffableDataSource() {
        dataSource = UICollectionViewDiffableDataSource<Int, String>(collectionView: collectionView) {
            collectionView, indexPath, item in

            let cellIdentifier = "SimpleCell"
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellIdentifier, for: indexPath)

            let itemCount = (self.sectionItems[indexPath.section] ?? []).count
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

    func reloadDiffableData() {
        var snapshot = NSDiffableDataSourceSnapshot<Int, String>()
        snapshot.appendSections(sections)

        for section in sections {
            snapshot.appendItems(sectionItems[section] ?? [], toSection: section)
        }

        dataSource?.apply(snapshot)
    }
}
