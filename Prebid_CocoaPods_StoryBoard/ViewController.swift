//
//  ViewController.swift
//  Prebid_CocoaPods_StoryBoard
//
//  Created by Aleksei Grachev on 13/04/25.
//


import PrebidMobile
import GoogleMobileAds
//import VeonPrebidMobileGAMEventHandlers
import PrebidMobileGAMEventHandlers


class ViewController: UIViewController, FullScreenContentDelegate {
    
    @IBOutlet weak var showInterstationButton: UIButton!
    @IBOutlet weak var GAMInterstitial: UIButton!
    @IBOutlet weak var GAMAndPrebidInterstitial: UIButton!
    @IBOutlet weak var showSimpleBunnerButton: UIButton!
    @IBOutlet weak var showRewardedVideoButton: UIButton!
    
    private var adUnit: InterstitialAdUnit?
    private var prebidInterstitial: InterstitialRenderingAdUnit?
    private var renderingInterstitial: InterstitialRenderingAdUnit?
    private var prebidBannerView: PrebidMobile.BannerView?
    private var gamBanner: AdManagerBannerView?
    private var rewardedAdUnit: RewardedAdUnit?
    private var rewardedVideoAdUnit: RewardedVideoAdUnit?
    
    private var adSize: CGSize?
    
    @IBAction func showInterstitialButtonPressed(_ sender: Any) {
        removeBanners()
        let configId = "test_interstitial_ios_1080x1920"
        //let configId = "test_interstitial_ios_1080x1920"
       // let configId = "test_interstitial_ios"
     //   let configId = "beepul_uz_universal_interstitial"
        addInterstitialAdUnitPrebid(configId: configId)
    }
    
    @IBAction func showSimpleBunnerButtonPressed(_ sender: Any) {
        removeBanners()
      //  createAd()
        addSimpleBannerToView()
    }
    
    @IBAction func showGamSimpleBanner(_ sender: Any) {
        removeBanners()
        addGamSimpleBannerToView()
    }
    
    @IBAction func GAMInterstitialPressed(_ sender: Any) {
        removeBanners()
        let configId = "test_interstitial_ios_1080x1920"
        let adUnitId = "/21775744923/example/interstitial"
        addInterstitialAdUnitGAM(configId: configId, adUnitId: adUnitId, minWidthPerc: 50, minHeightPerc: 50)
    }
    
    @IBAction func GAMandPrebidInterstitialPressed(_ sender: Any) {
        removeBanners()
        let configId = "beeline_uz_android_wheel_interstitial_test"
        let adUnitId = "/23081467975/beeline_uzbekistan_android/beeline_uz_android_universal_interstitial_test2"
        addInterstitialAdUnitGAMAndPrebid(configId: configId, adUnitId: adUnitId)
    }
    
    @IBAction func RewardedVideoPressed(_ sender: Any) {
        removeBanners()
        let configId = "test_video_content_320x100"
        let adUnitId = "/23081467975/janymda_tencent/Janymda_Tencent_rewarded/Janymda_Tencent_rewarded_iOS/Janymda_tencent_flappy_birds_rewarded_iOS_1"
     //   let adUnitId = "ca-app-pub-3940256099942544/5224354917"
        
   //     addRewardVideo(configId: configId, adUnitId: adUnitId)
      //  addInterstitialRewardVideo(configId: configId, adUnitId: adUnitId)
        loadGAMRewardedAd(adUnitId: adUnitId)
      //  createGAMVideoAd(configId: configId, adUnitId: adUnitId)
    }
    
    @IBAction func clearButtonPressed(_ sender: Any) {
        removeBanners()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        showInterstationButton.setTitle("Prebid Interstitial Ad", for: .normal)
        showInterstationButton.layer.cornerRadius = showInterstationButton.frame.height / 2
        GAMInterstitial.layer.cornerRadius = showSimpleBunnerButton.frame.height / 2
        GAMAndPrebidInterstitial.layer.cornerRadius = showSimpleBunnerButton.frame.height / 2
        showSimpleBunnerButton.layer.cornerRadius = showSimpleBunnerButton.frame.height / 2
        showRewardedVideoButton.layer.cornerRadius = showRewardedVideoButton.frame.height / 2
    }
    
    private func removeBanners() {
        if let bannerView = prebidBannerView {
            bannerView.removeFromSuperview()
            prebidBannerView = nil
        }
        
        if let gamBanner {
            gamBanner.removeFromSuperview()
        }
        
        prebidInterstitial?.delegate = nil
        prebidInterstitial = nil
        
        renderingInterstitial?.delegate = nil
        renderingInterstitial = nil
        
        adUnit = nil
    }
    
    private func addSimpleBannerToView() {
        let adSize = CGSize(width: 320, height: 50)
        let eventHandler = GAMBannerEventHandler(adUnitID: "_/23081467975/beeline_uzbekistan_android/beeline_uz_android_universal_320x50_test2",
                                                 //adUnitID: "empty",
                                                 validGADAdSizes: [AdSizeBanner].map(nsValue))
        prebidBannerView = BannerView(frame: CGRect(origin: .zero, size: adSize),
                                                   configID: "toffee_home_all_300x100",
//                                                   configID: "beeline_uz_android_universal_320x50_test2",
                                                   adSize: adSize,
                                                   eventHandler: eventHandler)
        if let prebidBannerView {
            prebidBannerView.delegate = self
            prebidBannerView.adFormat = .banner
            addBannerViewToView(prebidBannerView)
            prebidBannerView.loadAd()
        }
    }
    
    
    func createAd() {
        let adSize = CGSize(width: 320, height: 50)
        // 1. Create a GAMBannerEventHandler
        let eventHandler = GAMBannerEventHandler(
            adUnitID: "/21808260008/prebid_oxb_320x50_banner",
            validGADAdSizes: [AdSizeBanner].map(nsValue)
        )
        
        // 2. Create a BannerView
        prebidBannerView = BannerView(
            frame: CGRect(origin: .zero, size: adSize),
            configID: "prebid-demo-banner-320-50",
            adSize: adSize,
            eventHandler: eventHandler
        )
        
        if let prebidBannerView {
            prebidBannerView.delegate = self
            
            // Add Prebid banner view to the app UI
            addBannerViewToView(prebidBannerView)
            
            // 3. Load the banner ad
            prebidBannerView.loadAd()
        }
    }
    
    
    func addGamSimpleBannerToView() {
        // 1. Set global ORTB
//        let globalORTB = """
//        {
//          "ext": {
//            "myext": {
//              "test": 1
//            }
//          },
//          "displaymanager": "Google",
//          "displaymanagerver": "\(string(for: MobileAds.shared.versionNumber))"
//        }
//        """
     //   Targeting.shared.setGlobalORTBConfig(globalORTB)
        
        // 2. Create a BannerAdUnit
        adSize = CGSize(width: 320, height: 50)
        guard let adSize else { return }
        let adUnit = BannerAdUnit(configId: "beeline_uz_android_manual_veon_test_320x50_", size: adSize)
        adUnit.setAutoRefreshMillis(time: 30000)
        
        // 3. Configure banner parameters
        let parameters = BannerParameters()
        parameters.api = [Signals.Api.MRAID_2]
        adUnit.bannerParameters = parameters
        
        // 4. Set impression-level ORTB
       // adUnit.setImpORTBConfig("{\"bidfloor\":0.01,\"banner\":{\"battr\":[1,2,3,4]}}")
        
        // 5. Create a GAMBannerView
        gamBanner = AdManagerBannerView(adSize: adSizeFor(cgSize: adSize))
        gamBanner?.adUnitID = "/23081467975/janymda_tencent/Janymda_Tencent_rewarded/Janymda_Tencent_rewarded_iOS/Janymda_tencent_flappy_birds_rewarded_iOS_1"
      //  gamBanner?.rootViewController = self
        gamBanner?.delegate = self
        
        // Add GMA SDK banner view to the app UI
//        if let gamBanner {
//            addGamBannerViewToView(gamBanner)
//        }
        
        // 6. Make a bid request to Prebid Server
        let gamRequest = AdManagerRequest()
        adUnit.fetchDemand(adObject: gamRequest) { [weak self] resultCode in
            guard let self, let gamBanner = self.gamBanner else { return }
            print("Prebid demand fetch for GAM \(resultCode.name())")
            
            // 7. Load GAM Ad
            gamBanner.load(gamRequest)
        }
    }
    
    private func loadPrebidAdDirectly() {
     //   let adSize = CGSize(width: 320, height: 50)
        guard let adSize else { return }
        // Remove GAM banner if it exists
     //   gamBanner?.removeFromSuperview()
    //    gamBanner = nil
            
        prebidBannerView = BannerView(
            frame: CGRect(
                origin: .zero,
                size: adSize
            ),
            configID: "beeline_uz_android_manual_veon_test_320x50",
            adSize: adSize
        )
        
        // 2. Configure the BannerView
        prebidBannerView?.delegate = self
        prebidBannerView?.adFormat = .banner
        
        // Add Prebid banner view to the app UI
        if let prebidBannerView {
            addBannerViewToView(prebidBannerView)
        }
        
        // 3. Load the banner ad
        prebidBannerView?.loadAd()
    }
    
    
//    func createAd() {
//        // 1. Create a BannerView
//        prebidBannerView = BannerView(frame: CGRect(origin: .zero, size: adSize), configID: storedImpDisplayBanner, adSize: adSize)
//        
//        // 2. Configure the BannerView
//        prebidBannerView.delegate = self
//        prebidBannerView.adFormat = .banner
//        prebidBannerView.videoParameters.placement = .InBanner
//        
//        // Add Prebid banner view to the app UI
//        bannerView.addSubview(prebidBannerView)
//        
//        // 3. Load the banner ad
//        prebidBannerView.loadAd()
//    }
    
    private func addBannerViewToView<T: UIView>(_ bannerView: T) {
        bannerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bannerView)
        view.addConstraints([
            NSLayoutConstraint(item: bannerView, attribute: .bottom, relatedBy: .equal, toItem: view.safeAreaLayoutGuide, attribute: .bottom, multiplier: 1, constant: 0),
            NSLayoutConstraint(item: bannerView, attribute: .centerX, relatedBy: .equal, toItem: view, attribute: .centerX, multiplier: 1, constant: 0)
        ])
    }
    
    private func addInterstitialAdUnitPrebid(configId: String) {
        prebidInterstitial = InterstitialRenderingAdUnit(configID: configId,
                                                         minSizePercentage: CGSize(width: 50, height: 50))
        prebidInterstitial?.delegate = self
        
        print("Prebid interstitial downloading...")
        prebidInterstitial?.loadAd()
    }
    
    private func addInterstitialAdUnitGAM(configId: String, adUnitId: String, minWidthPerc: Int, minHeightPerc: Int) {
        // 1. Create a GAMInterstitialEventHandler
        adUnit = InterstitialAdUnit(configId: configId,
                                    minWidthPerc: minWidthPerc,
                                    minHeightPerc: minHeightPerc)
        adUnit?.adFormats = [.banner]
        
        // 2. Make a bid request to Prebid Server
        let gamRequest = AdManagerRequest()
        
        adUnit?.fetchDemand(adObject: gamRequest) { [weak self] resultCode in
            //                PrebidDemoLogger.shared.info("Prebid demand fetch for GAM \(resultCode.name())")
            print(resultCode.name())
            
            // 3. Load a GAM interstitial ad
            InterstitialAd.load(
                with: adUnitId,
                request: gamRequest
            ) { ad, error in
                guard let self else { return }
                
                if let error {
                    print("Failed to load interstitial ad with error: \(error.localizedDescription)")
                } else if let ad {
                    // 4. Present the interstitial ad
                    ad.fullScreenContentDelegate = self
                    ad.present(from: self)
                }
            }
        }
    }
    
    private func addInterstitialAdUnitGAMAndPrebid(configId: String, adUnitId: String) {
        // 1. Create a GAMInterstitialEventHandler
        let eventHandler = GAMInterstitialEventHandler(adUnitID: adUnitId)
        
        // 2. Create a InterstitialRenderingAdUnit
        renderingInterstitial = InterstitialRenderingAdUnit(configID: configId, eventHandler: eventHandler)
        renderingInterstitial?.delegate = self
        renderingInterstitial?.adFormats = [.banner]
        
        // 3. Load the interstitial ad
        renderingInterstitial?.loadAd()
    }
    
    private func addInterstitialRewardVideo(configId: String, adUnitId: String) {
        // 1. Create a GAMInterstitialEventHandler
        let eventHandler = GAMInterstitialEventHandler(adUnitID: adUnitId)
        
        // 2. Create a InterstitialRenderingAdUnit
        renderingInterstitial = InterstitialRenderingAdUnit(configID: configId, eventHandler: eventHandler)
        renderingInterstitial?.delegate = self
        renderingInterstitial?.adFormats = [.video]
        
        // 3. Load the interstitial ad
        renderingInterstitial?.loadAd()
    }
    
    private func addRewardVideo(configId: String, adUnitId: String) {
        let size = CGSize(width: 50, height: 50)
        let eventHandler = GAMRewardedAdEventHandler(adUnitID: adUnitId)
        rewardedAdUnit = RewardedAdUnit(configID: configId, minSizePercentage: size, eventHandler: eventHandler)
        rewardedAdUnit?.adFormats = [.video]
//        rewardedAdUnit?.siz .addSize(width: 320, height: 100
//        let videoParams = VideoParameters(mimes: ["video/mp4"])
        
//        let videoParams = VideoParameters(mimes: ["video/mp4", "video/quicktime", "video/x-m4v", "video/3gpp", "video/3gpp2"])
//            videoParams.protocols = [2, 5]
//            videoParams.playbackMethod = [2]
//           // videoParams.delivery = [3]
//            videoParams.placement = 5
//            
            // Apply video parameters to explicitly indicate this is a video ad
      //  rewardedAdUnit?.videoParameters = videoParams
            
            // Explicitly set ad format to video only
            rewardedAdUnit?.adFormats = [.video]
        
        
        rewardedAdUnit?.delegate = self
        print("Loading Rewarded ad with configId: \(configId), adUnitId: \(adUnitId)")
        rewardedAdUnit?.loadAd()
    }
    
    private func createGAMVideoAd(configId: String, adUnitId: String) {
        // 1. Create an RewardedVideoAdUnit
        rewardedVideoAdUnit = RewardedVideoAdUnit(configId: configId)
        
        // 2. Configure video parameters
        let parameters = VideoParameters(mimes: ["video/mp4"])
        parameters.protocols = [Signals.Protocols.VAST_2_0]
        parameters.playbackMethod = [Signals.PlaybackMethod.AutoPlaySoundOff]
        rewardedVideoAdUnit?.videoParameters = parameters
        
        // 3. Make a bid request to Prebid Server
        let gamRequest = AdManagerRequest()
        rewardedVideoAdUnit?.fetchDemand(adObject: gamRequest) { [weak self] resultCode in
       //     PrebidDemoLogger.shared.info("Prebid demand fetch for GAM \(resultCode.name())")
            
            // 4. Load the GAM rewarded ad
            RewardedAd.load(with: adUnitId, request: gamRequest) { [weak self] ad, error in
                guard let self else { return }
                if let error {
                print("Failed to load rewarded ad with error: \(error.localizedDescription)")
                } else if let ad {
                    // 5. Present the interstitial ad
                    ad.fullScreenContentDelegate = self
                    ad.present(from: self, userDidEarnRewardHandler: {
                        _ = ad.adReward
                    })
                }
            }
        }
    }
    
    private func loadGAMRewardedAd(adUnitId: String) {
        let request = Request()
        RewardedAd.load(with: adUnitId, request: request) { [weak self] ad, error in
            if let error {
                print("Failed to load rewarded ad: \(error.localizedDescription)")
                return
            }
            print("Rewarded ad loaded.")
            ad?.present(from: self) {
             //   print("User earned reward of \(ad.reward.amount) \(ad?.reward.type)")
            }
            ad?.fullScreenContentDelegate = self
        }
    }
    
}

// MARK: - InterstitialAdUnitDelegate
extension ViewController: InterstitialAdUnitDelegate {
    
    func interstitialDidReceiveAd(_ interstitial: InterstitialRenderingAdUnit) {
        print("Prebid interstitial have been loaded successfully.")
        interstitial.show(from: self)
    }
    
    func interstitial(_ interstitial: InterstitialRenderingAdUnit, didFailToReceiveAdWithError error: Error?) {
        print("Downloading error for Prebid interstitial: \(error?.localizedDescription ?? "unwknown error")")
    }
    
    func interstitialWillLeaveApplication(_ interstitial: InterstitialRenderingAdUnit) {
        print("An user left the application from interstitial")
    }
    
    func interstitialDidClickAd(_ interstitial: InterstitialRenderingAdUnit) {
        print("An user have clicked on interstitial")
    }
    
    func interstitialDidCloseAd(_ interstitial: InterstitialRenderingAdUnit) {
        print("Interstitial is closed")
    }
    
}

extension ViewController: PrebidMobile.BannerViewDelegate {
    
    func bannerViewPresentationController() -> UIViewController? {
        return self
    }
    func bannerView(_ bannerView: PrebidMobile.BannerView, didFailToReceiveAdWith error: Error) {
        print("Banner view did fail to receive ad with error: \(error)")
    }
    
}

extension ViewController: RewardedAdUnitDelegate {
    
    func rewardedAdDidReceiveAd(_ rewardedAd: RewardedAdUnit) {
        print("LOG: Rewarded ad unit received ad")
        if rewardedAd.isReady {
            rewardedAd.show(from: self)
        }
    }
    
    func rewardedAd(_ rewardedAd: RewardedAdUnit, didFailToReceiveAdWithError error: Error?) {
        print("LOG: Rewarded ad unit failed to receive ad with error: \(error?.localizedDescription ?? "")")
    }
    
    func rewardedAdUserDidEarnReward(_ rewardedAd: RewardedAdUnit, reward: PrebidReward) {
        print("LOG: User did earn reward: type - \(reward.type ?? ""), count - \(reward.count ?? 0)")
    }
    
}

// MARK: - GADBannerViewDelegate
 
extension ViewController: GoogleMobileAds.BannerViewDelegate {

 func bannerViewDidReceiveAd(_ bannerView: GoogleMobileAds.BannerView) {
     if let gamBanner {
         addBannerViewToView(gamBanner)
     }
     AdViewUtils.findPrebidCreativeSize(bannerView, success: { size in
         guard let bannerView = bannerView as? AdManagerBannerView else { return }
         bannerView.resize(adSizeFor(cgSize: size))
     }, failure: { (error) in
         print("Error occuring during searching for Prebid creative size: \(error)")
     })
 }
 
 func bannerView(
     _ bannerView: GoogleMobileAds.BannerView,
     didFailToReceiveAdWithError error: Error
 ) {
     print("GAM did fail to receive ad with error: \(error)")
     
     // Fallback to Prebid ad when GAM fails
     loadPrebidAdDirectly()
 }
}
