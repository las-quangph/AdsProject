//
//  TestAdsVC.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import UIKit
import GoogleMobileAds
import VungleAdsSDK
import AppLovinSDK

struct NameImg {
    let name: String
    let imgName: String
}

extension Notification.Name {
    static let sdkReady = Notification.Name("sdkReady")
}

class TestAddVC: UIViewController {
    
    @IBOutlet weak var viewBanner: UIView!
    @IBOutlet weak var tableView: UITableView!
    
    var nameData: [NameImg] = [
        NameImg(name: "Image 1", imgName: "home-decor-1"),
        NameImg(name: "Image 2", imgName: "home-decor-2"),
        NameImg(name: "Image 3", imgName: "home-decor-3"),
        NameImg(name: "Image 4", imgName: "ivana-square"),
        NameImg(name: "Image 5", imgName: "ivancik"),
        NameImg(name: "Image 6", imgName: "kal-visuals-square"),
        NameImg(name: "Image 7", imgName: "marie"),
        NameImg(name: "Image 8", imgName: "team-1"),
        NameImg(name: "Image 9", imgName: "team-2"),
        NameImg(name: "Image 10", imgName: "team-3"),
        NameImg(name: "Image 11", imgName: "team-4")
    ]
    
    private var nativeAd: NativeAd?
    private var nativeAdVungLe: VungleNative?
    private var lovinNativeView: MANativeAdView?
    private var lovinNativeAd: MAAd?
    private let lovinNative = AppLovinNative()
    
    var admobNative: NativeAd?
    var applovinNativeView: MANativeAdView?
    var vungleNative: VungleNative?
    private var hasLoadedAds = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        NotificationCenter.default.addObserver(self, selector: #selector(setupAds), name: .sdkReady, object: nil)
    }
    
    @objc private func setupAds() {
        guard !hasLoadedAds else { return }
        hasLoadedAds = true
        BannerManager.shared.loadBanner(into: viewBanner, rootVC: self)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            self?.loadNativeAds()
        }
    }
    
    private func loadNativeAds() {
        NativeManager.shared.loadNative(in: self) { [weak self] in
            guard let self = self else { return }
            self.admobNative = NativeManager.shared.admobAd
            self.applovinNativeView = NativeManager.shared.applovinView
            self.vungleNative = NativeManager.shared.vungleAd
            
            if self.admobNative != nil {
                print("AdMob native loaded")
            }
            if self.applovinNativeView != nil {
                print("AppLovin native loaded")
            }
            if self.vungleNative != nil {
                print("Vungle native loaded")
            }
            self.tableView.reloadData()
        }
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "ItemCell", bundle: nil), forCellReuseIdentifier: ItemCell.identifier)
        tableView.register(UINib(nibName: "AddsCell", bundle: nil), forCellReuseIdentifier: AddsCell.identifier)
        tableView.register(UINib(nibName: "NativeAds", bundle: nil), forCellReuseIdentifier: NativeAds.identifier)
    }
    
    @IBAction func showInterstitial(_ sender: Any) {
        InterstitialManager.shared.show(from: self)
        if let sdk = InterstitialManager.shared.lastShownSDK {
            print("User is watching: \(sdk)")
        }
        
    }
    
    @IBAction func showReward(_ sender: Any) {
        RewardedManager.shared.show(from: self) {
            if let sdk = RewardedManager.shared.lastShownSDK {
                print("Reward came from: \(sdk)")
            }
        }
    }
}

extension TestAddVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        1
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        nameData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 3 {
            return showNative(in: tableView, at: indexPath)
        }
        
        let cell = tableView.dequeueReusableCell(withIdentifier: ItemCell.identifier, for: indexPath) as! ItemCell
        let item = nameData[indexPath.section]
        cell.titleLabel.text = item.name
        cell.imgView.image = UIImage(named: item.imgName)
        
        return cell
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 3 {
            return 300
        }
        return 250
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        20
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }
    
    func showNative(in tableView: UITableView, at indexPath: IndexPath) -> UITableViewCell {
        if let ad = admobNative {
            let cell = tableView.dequeueReusableCell(withIdentifier: AddsCell.identifier, for: indexPath) as! AddsCell
            cell.addsView.subviews.forEach { $0.removeFromSuperview() }
            if let adView = cell.setNativeAdView() {
                AdMobNative.shared.bind(ad: ad, into: adView)
            }
            return cell
        }
        
        if let adView = applovinNativeView {
            let cell = tableView.dequeueReusableCell(withIdentifier: "NativeCell", for: indexPath)
            addFullsize(adView, into: cell)
            return cell
        }
        
        if let ad = vungleNative {
            let cell = tableView.dequeueReusableCell(withIdentifier: NativeAds.identifier, for: indexPath) as! NativeAds
            cell.bind(ad, viewController: self)
            return cell
        }
        
        return UITableViewCell()
    }
    
    func addFullsize(_ child: UIView, into cell: UITableViewCell) {
        cell.contentView.subviews.forEach { $0.removeFromSuperview() }
        cell.contentView.addSubview(child)
        
        child.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            child.topAnchor.constraint(equalTo: cell.contentView.topAnchor),
            child.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor),
            child.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor),
            child.bottomAnchor.constraint(equalTo: cell.contentView.bottomAnchor)
        ])
    }
    
}

extension TestAddVC: NativeAdServiceDelegate, AppLovinNativeDelegate, VungleNativeServiceDelegate {
    func onNativeLoaded(_ ad: NativeAd) {
        self.admobNative = ad
        tableView.reloadData()
    }
    func onNativeFailed() {
        print("AdMob native failed")
    }
    
    func nativeLoaded(adView: MANativeAdView, ad: MAAd) {
        self.applovinNativeView = adView
        tableView.reloadData()
    }
    func nativeFailed() {
        print("AppLovin native failed")
    }
    
    func onNativeLoaded(ad: VungleNative) {
        self.vungleNative = ad
        tableView.reloadData()
    }
}
