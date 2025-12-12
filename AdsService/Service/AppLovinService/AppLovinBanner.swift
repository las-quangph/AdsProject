//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import AppLovinSDK
import UIKit

class AppLovinBanner {

    static func attachBanner(into container: UIView) {
        let banner = MAAdView(adUnitIdentifier: LovinUnitConfig.banner)
        banner.backgroundColor = .lightGray

        container.addSubview(banner)
        banner.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            banner.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            banner.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            banner.topAnchor.constraint(equalTo: container.topAnchor),
            banner.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])

        banner.loadAd()
    }
}
