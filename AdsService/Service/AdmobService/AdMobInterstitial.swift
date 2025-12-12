//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import GoogleMobileAds

class AdMobInterstitial: NSObject, FullScreenContentDelegate {

    static let shared = AdMobInterstitial()
    var ad: InterstitialAd?

    func load() {
        ad?.fullScreenContentDelegate = self
        ad = nil
        InterstitialAd.load(with: AdUnitConfig.interstitial,
                            request: ConsentManager.shared.buildRequest()) { ad, error in
            if let error = error {
                print("Interstitial Load:", error)
                return
            }
            self.ad = ad
        }
    }

    func show(from vc: UIViewController) {
        if let ad = ad {
            ad.present(from: vc)
        } else {
            load()
        }
    }

    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        load()
    }
}
