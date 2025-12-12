//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import GoogleMobileAds
import UIKit

class AdMobAppOpen: NSObject, FullScreenContentDelegate {

    static let shared = AdMobAppOpen()

    private var ad: AppOpenAd?
    private var isLoading = false
    var isReady: Bool { return ad != nil }

    func load() {
        ad?.fullScreenContentDelegate = self
        if isLoading || ad != nil { return }
        isLoading = true

        AppOpenAd.load(with: AdUnitConfig.appOpen, request: ConsentManager.shared.buildRequest()) { ad, error in
            self.isLoading = false
            if let error = error {
                print("AppOpen Load:", error)
                return
            }
            self.ad = ad
        }
    }

    func show(from root: UIViewController) {
        guard let ad = ad else { load(); return }
        ad.present(from: root)
    }

    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        self.ad = nil
        load()
    }
}
