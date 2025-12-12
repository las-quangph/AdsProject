//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import VungleAdsSDK
import UIKit

class VungleAppOpen: NSObject, VungleInterstitialDelegate {

    static let shared = VungleAppOpen()

    private var appOpen: VungleInterstitial?
    private var ready = false
    private var hasShown = false
    private var loading = false
    var isReady: Bool { return ready }

    private var placementId = VungLeUnitConfig.appOpen

    func configure(_ placementId: String) {
        self.placementId = placementId
    }

    func load() {
        guard !loading else { return }

        loading = true
        appOpen = VungleInterstitial(placementId: placementId)
        appOpen?.delegate = self
        appOpen?.load()
    }

    func showIfAvailable(from vc: UIViewController) {
        guard ready else { return }

        appOpen?.present(with: vc)
        ready = false
        hasShown = true
    }

    func interstitialAdDidLoad(_ interstitial: VungleInterstitial) {
        ready = true
        loading = false
    }

    func interstitialAdDidDismiss(_ interstitial: VungleInterstitial) {
        ready = false
        load()
    }

    func interstitialAdDidFailToLoad(_ interstitial: VungleInterstitial, withError error: NSError) {
        loading = false
        ready = false
    }
}
