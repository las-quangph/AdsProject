//
//  NativeAds.swift
//  ExamVungle
//
//  Created by Quang Phạm on 10/12/25.
//

import UIKit
import VungleAdsSDK

class NativeAds: UITableViewCell {
    
    static var identifier = "NativeAds"
    
    @IBOutlet weak var nativeAdView: UIView!
    @IBOutlet weak var iconView: UIImageView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var ratingLbl: UILabel!
    @IBOutlet weak var sponsorLbl: UILabel!
    @IBOutlet weak var adTextLbl: UILabel!
    @IBOutlet weak var downloadBtn: UIButton!
    @IBOutlet weak var mediaView: MediaView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    private var ad: VungleNative?
    
    override func prepareForReuse() {
        super.prepareForReuse()
        ad?.unregisterView()
    }
    

    func bind(_ nativeAd: VungleNative, viewController: UIViewController) {
        self.ad = nativeAd

        titleLbl.text = nativeAd.title
        ratingLbl.text = "Rating: \(nativeAd.adStarRating)"
        sponsorLbl.text = nativeAd.sponsoredText
        adTextLbl.text = nativeAd.bodyText
        downloadBtn.setTitle(nativeAd.callToAction, for: .normal)

        nativeAd.registerViewForInteraction(
            view: nativeAdView,
            mediaView: mediaView,
            iconImageView: iconView,
            viewController: viewController,
            clickableViews: [iconView, downloadBtn, nativeAdView]
        )
    }
}
