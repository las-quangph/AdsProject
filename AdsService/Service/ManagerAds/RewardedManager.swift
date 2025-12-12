//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import UIKit

class RewardedManager {

    static let shared = RewardedManager()
    var lastShownSDK: AdSDK?

    func load() {
        AdMobRewarded.shared.load()
        AppLovinRewarded.shared.load()
        VungleRewardedService.shared.load()
    }

    func show(from vc: UIViewController, onReward: @escaping () -> Void) {

        if !RemoteConfigManager.shared.rewardEnabled {
            print("Rewarded disabled")
            return
        }

        let order = AdPriority.rewardOrder
        tryShow(priority: order, index: 0, from: vc, onReward: onReward)
    }
    
    private func tryShow(priority: [AdSDK], index: Int,
                         from vc: UIViewController,
                         onReward: @escaping () -> Void) {
        
        if index >= priority.count {
            print("No Reward Ready")
            return
        }
        
        switch priority[index] {
            
        case .admob:
            if let ad = AdMobRewarded.shared.ad {
                lastShownSDK = .admob
                print("Showing Reward: ADMOB")
                AdMobRewarded.shared.show(from: vc) { _ in onReward() }
            } else {
                tryShow(priority: priority, index: index+1, from: vc, onReward: onReward)
            }

        case .applovin:
            if AppLovinRewarded.shared.isReady {
                lastShownSDK = .applovin
                print("Showing Reward: APPLOVIN")
                AppLovinRewarded.shared.show { _ in onReward() }
            } else {
                tryShow(priority: priority, index: index+1, from: vc, onReward: onReward)
            }
            
        case .vungle:
            if VungleRewardedService.shared.isReady {
                lastShownSDK = .vungle
                print("Showing Reward: VUNGLE")
                VungleRewardedService.shared.show(from: vc) { onReward() }
            } else {
                tryShow(priority: priority, index: index+1, from: vc, onReward: onReward)
            }
        }
    }
}
