//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import VungleAdsSDK
import UIKit

class VungleRewardedService: NSObject, VungleRewardedDelegate {

    static let shared = VungleRewardedService()
    private var rewarded: VungleRewarded?
    private var ready = false
    private var rewardCallback: (() -> Void)?
    var isReady: Bool { return ready }

    func load() {
        rewarded = VungleRewarded(placementId: VungLeUnitConfig.rewarded)
        rewarded?.delegate = self
        rewarded?.load()
    }

    func show(from vc: UIViewController, onReward: @escaping () -> Void) {
        rewardCallback = onReward
        guard ready, let ad = rewarded else {
            return
        }
        ad.present(with: vc)
        ready = false
    }

    // MARK: Delegate
    func rewardedAdDidLoad(_ rewarded: VungleRewarded) {
        ready = true
    }

    func rewardedAdDidRewardUser(_ rewarded: VungleRewarded) {
        rewardCallback?()
    }

    func rewardedAdDidClose(_ rewarded: VungleRewarded) {
        ready = false
        load()
    }
}
