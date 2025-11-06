import PrebidMobile
import GoogleMobileAds
import PrebidMobileGAMEventHandlers

class ViewController: UIViewController, FullScreenContentDelegate {
    
    private struct Constant {
        static let adUnitID: String = "/21775744923/example/interstitial" // Replace '/21775744923/example/interstitial' with the actual ID provided by your VEON AdTech manager
        static let configID: String = "test_interstitial" // Replace 'test_interstitial' with the actual ID provided by your VEON AdTech manager
    }
    
    private func addInterstitialAdUnitGAMAndPrebid() {
        // 1. Create a GAMInterstitialEventHandler
        let eventHandler = GAMInterstitialEventHandler(adUnitID: adUnitId)
        
        // 2. Create a InterstitialRenderingAdUnit
        renderingInterstitial = InterstitialRenderingAdUnit(configID: configId, eventHandler: eventHandler)
        renderingInterstitial?.delegate = self
        renderingInterstitial?.adFormats = [.banner]
        
        // 3. Load the interstitial ad
        renderingInterstitial?.loadAd()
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





class ViewController: UIViewController {
    
    private struct Constant {
        static let width: Int = 320 // Replace 320 with the actual width provided by your VEON AdTech manager
        static let heigth: Int = 50 // Replace 50 with the actual height provided by your VEON AdTech manager
        static let adUnitID: String = "/21775744923/example/fixed-size-banner'" // Replace '/21775744923/example/fixed-size-banner' with the actual ID provided by your VEON AdTech manager
        static let configID: String = "test_320x50" // Replace 'test_320x50' with the actual ID provided by your VEON AdTech manager
    }
    
    private var prebidBannerView: PrebidMobile.BannerView?
    
    ...
    
    private func addRenderBannerToView() {
        let adSize = CGSize(width: Constant.width, height: Constant.heigth)
        let eventHandler = GAMBannerEventHandler(adUnitID: Constant.adUnitID,
                                                 validGADAdSizes: [AdSizeBanner].map(nsValue))
        prebidBannerView = PrebidMobile.BannerView(frame: CGRect(origin: .zero, size: adSize),
                                                   configID: Constant.configID,
                                                   adSize: adSize,
                                                   eventHandler: eventHandler)
        if let prebidBannerView {
            prebidBannerView.delegate = self
            prebidBannerView.adFormat = .banner
            prebidBannerView.loadAd()
            
            view.addSubview(bannerView)
        }
    }
    
}

extension ViewController: PrebidMobile.BannerViewDelegate {
    
    func bannerViewPresentationController() -> UIViewController? {
        return self
    }
    func bannerView(_ bannerView: PrebidMobile.BannerView, didFailToReceiveAdWith error: Error) {
        print("Banner view did fail to receive ad with error: \(error)")
    }
    func bannerView(_ bannerView: BannerView, didReceiveAdWithAdSize adSize: CGSize) {
        print("Ad loaded successfully.")
    }
    
}

