//
//  SearchPresenterSpy.swift
//  nesine-ios-casestudyTests
//
//  Created by Furkan Yıldırım on 15.11.2026.
//

import UIKit
@testable import nesine_ios_casestudy

final class SearchPresenterSpy: SearchPresentationLogic {

    var presentedApps: [[SoftwareAppDTO]] = []
    var presentedSearchStrings: [String] = []
    var presentedErrors: [NetworkError] = []
    var onPresentSearchResults: (() -> Void)?
    var onPresentError: (() -> Void)?

    func presentLoading() {}

    func presentSearchResults(apps: [SoftwareAppDTO], searchString: String) {
        presentedApps.append(apps)
        presentedSearchStrings.append(searchString)
        onPresentSearchResults?()
    }

    func presentImage(url: URL, image: UIImage?) {}

    func presentFavorite(trackId: Int, isFavorite: Bool) {}

    func presentError(_ error: NetworkError) {
        presentedErrors.append(error)
        onPresentError?()
    }
}
