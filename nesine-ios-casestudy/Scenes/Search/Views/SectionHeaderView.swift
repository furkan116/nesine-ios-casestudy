//
//  SectionHeaderView.swift
//  nesine-ios-casestudy
//
//  Created by Furkan Yıldırım on 14.11.2026.
//

import UIKit
import SnapKit

protocol SectionHeaderViewDelegate: AnyObject {
    func favoritePressed(trackId: Int)
}

struct SectionHeaderModel {
    let id: Int?
    let title: String
    let isFavorite: Bool
    weak var delegate: SectionHeaderViewDelegate?
}

final class SectionHeaderView: UICollectionReusableView {

    static let reuseIdentifier = "SectionHeaderView"

    var id: Int = -1
    var isFavorite: Bool = false

    weak var delegate: SectionHeaderViewDelegate?

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .headline)
        label.textColor = .label
        return label
    }()

    private let favoriteButton: UIButton = {
        let button = UIButton()
        button.setTitle("favori", for: .normal)
        button.setTitleColor(.red, for: .normal)
        return button
    }()

    @objc func pressed() {
        delegate?.favoritePressed(trackId: id)
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(titleLabel)
        addSubview(favoriteButton)

        favoriteButton.addTarget(self, action: #selector(pressed), for: .touchUpInside)

        titleLabel.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(16)
            make.top.bottom.equalToSuperview().inset(4)
        }

        favoriteButton.snp.makeConstraints { make in
            make.height.equalTo(20)
            make.width.equalTo(50)
            make.right.equalTo(-12)
            make.centerY.equalToSuperview()
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with model: SectionHeaderModel) {
        id = model.id ?? -1
        titleLabel.text = model.title
        isFavorite = model.isFavorite
        delegate = model.delegate
        favoriteButton.setTitleColor(model.isFavorite ? .red : .blue, for: .normal)
    }
}
