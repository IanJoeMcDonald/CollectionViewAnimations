//
//  CollectionSection.swift
//  CollectionViewAnimationsDDS
//
//  Created by Ian McDonald on 24/09/25.
//
import Foundation

final class CollectionSection: Hashable {
    static func == (lhs: CollectionSection, rhs: CollectionSection) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    private let id = UUID()
    var items: [CollectionItem]

    init(items: [CollectionItem]) {
        self.items = items
    }
}

extension DispatchQueue {
    static let userMutatingLock = DispatchQueue(label: "person.lock.queue")
}
