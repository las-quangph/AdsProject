//
//  Untitled 2.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import VungleAdsSDK
import UIKit

class VungleInterstitialService: NSObject, VungleInterstitialDelegate {

    static let shared = VungleInterstitialService()

    private var interstitial: VungleInterstitial?
    private var ready = false
    var isReady: Bool { return ready }

    func load() {
        interstitial = VungleInterstitial(placementId: VungLeUnitConfig.interstitial)
        interstitial?.delegate = self
        interstitial?.load()
    }

    func show(from vc: UIViewController) {
        guard ready, let ad = interstitial else {
            return
        }
        ad.present(with: vc)
        ready = false
    }

    // MARK: Delegate
    func interstitialAdDidLoad(_ interstitial: VungleInterstitial) {
        ready = true
    }

    func interstitialAdDidDismiss(_ interstitial: VungleInterstitial) {
        ready = false
        load()
    }
}
