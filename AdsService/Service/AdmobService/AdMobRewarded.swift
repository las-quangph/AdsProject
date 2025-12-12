//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import GoogleMobileAds

class AdMobRewarded: NSObject, FullScreenContentDelegate {

    static let shared = AdMobRewarded()
    var ad: RewardedAd?
    var isReady: Bool { return ad != nil }

    func load() {
        ad?.fullScreenContentDelegate = self
        RewardedAd.load(with: AdUnitConfig.rewarded, request: ConsentManager.shared.buildRequest()) { ad, error in
            if let error = error {
                print("Rewarded Load:", error)
                return
            }
            self.ad = ad
        }
    }

    func show(from vc: UIViewController, onEarn: @escaping (AdReward) -> Void) {
        guard let ad = ad else { load(); return }

        ad.present(from: vc) {
            let reward = ad.adReward
            onEarn(reward)
        }
    }

    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        load()
    }
}
