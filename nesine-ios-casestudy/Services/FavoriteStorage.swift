//
//  FavoriteStorage.swift
//  nesine-ios-casestudy
//
//  Created by Furkan Yıldırım on 26.11.2026.
//

import Foundation

class FavoriteStorage {

    static var shared: FavoriteStorage = FavoriteStorage()

    var favoriApps: [Int] = []

    func favoritePressed(trackId: Int) {
        if let index = FavoriteStorage.shared.favoriApps.firstIndex(of: trackId) {
            FavoriteStorage.shared.favoriApps.remove(at: index)
        } else {
            FavoriteStorage.shared.favoriApps.append(trackId)
        }
    }
}
