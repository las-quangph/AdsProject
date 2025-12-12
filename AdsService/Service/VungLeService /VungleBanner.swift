//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import VungleAdsSDK
import UIKit

class VungleBanner: NSObject, VungleBannerViewDelegate {

    static let shared = VungleBanner()
    private var banner: VungleBannerView?

    func load(into container: UIView) {
        banner = VungleBannerView(
            placementId: VungLeUnitConfig.banner,
            vungleAdSize: .VungleAdSizeFromCGSize(CGSize(width: 320, height: 50))
        )
        banner?.delegate = self
        banner?.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(banner!)
        NSLayoutConstraint.activate([
            banner!.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            banner!.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            banner!.topAnchor.constraint(equalTo: container.topAnchor),
            banner!.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])

        banner?.load()
    }

    // MARK: Delegate
    func bannerAdDidLoad(_ bannerView: VungleBannerView) {
        print("Vungle Banner Loaded")
    }

    func bannerAdDidFail(_ bannerView: VungleBannerView, withError error: NSError) {
        print("Vungle Banner Failed: \(error.localizedDescription)")
    }
}
