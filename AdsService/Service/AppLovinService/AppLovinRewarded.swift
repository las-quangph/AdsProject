//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import AppLovinSDK

class AppLovinRewarded: NSObject, MARewardedAdDelegate {
    static let shared = AppLovinRewarded()
    private var rewardedAd: MARewardedAd!
    private var retryAttempt = 0.0
    private var rewardCallback: ((MAReward) -> Void)?
    var isReady: Bool { return rewardedAd?.isReady ?? false }

    func load() {
        rewardedAd = MARewardedAd.shared(withAdUnitIdentifier: LovinUnitConfig.rewarded)
        rewardedAd.delegate = self
        rewardedAd.load()
    }

    func show(onReward: @escaping (MAReward) -> Void) {
        rewardCallback = onReward

        if rewardedAd.isReady {
            rewardedAd.show()
        } else {
            rewardedAd.load()
        }
    }

    func didLoad(_ ad: MAAd) {
        retryAttempt = 0
    }

    func didHide(_ ad: MAAd) {
        rewardedAd.load()
    }

    func didRewardUser(for ad: MAAd, with reward: MAReward) {
        rewardCallback?(reward)
    }

    func didFailToLoadAd(forAdUnitIdentifier adUnitIdentifier: String, withError error: MAError) {
        retryAttempt += 1
        let delay = pow(2.0, min(6.0, retryAttempt))

        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            self.rewardedAd.load()
        }
    }
    
    func didDisplay(_ ad: MAAd) {
        
    }
    
    func didClick(_ ad: MAAd) {
        
    }
    
    func didFail(toDisplay ad: MAAd, withError error: MAError) {
        
    }
}
