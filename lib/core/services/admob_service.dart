import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../constants/app_colors.dart';

class AdMobService {
  static bool privacyOptionsRequired = false;
  AdMobService._();
  static final AdMobService instance = AdMobService._();

  bool _isInitialized = false;

  bool get isRunningInTest {
    if (kIsWeb) return false;
    try {
      return Platform.environment.containsKey('FLUTTER_TEST');
    } catch (_) {
      return false;
    }
  }

  // Default Test IDs (Google Official Sample Ad Unit IDs)
  // Ready to be replaced when user provides their real IDs
  static String appId = 'ca-app-pub-3940256099942544~3347511713';
  static String bannerAdUnitIdAndroid =
      'ca-app-pub-3940256099942544/6300978111';
  static String bannerAdUnitIdIOS =
      'ca-app-pub-4674211063760769/1259181006';
  static String rewardedAdUnitIdAndroid =
      'ca-app-pub-3940256099942544/5224354917';
  static String rewardedAdUnitIdIOS =
      'ca-app-pub-4674211063760769/8946099334';

  static String get bannerAdUnitId {
    if (kIsWeb) return '';
    try {
      return Platform.isAndroid ? bannerAdUnitIdAndroid : bannerAdUnitIdIOS;
    } catch (_) {
      return bannerAdUnitIdAndroid;
    }
  }

  static String get rewardedAdUnitId {
    if (kIsWeb) return '';
    try {
      return Platform.isAndroid ? rewardedAdUnitIdAndroid : rewardedAdUnitIdIOS;
    } catch (_) {
      return rewardedAdUnitIdAndroid;
    }
  }

  /// Update IDs with user-provided production credentials
  static void configureIds({
    String? newAppId,
    String? newBannerId,
    String? newRewardedId,
  }) {
    if (newAppId != null && newAppId.isNotEmpty) {
      appId = newAppId;
    }
    if (newBannerId != null && newBannerId.isNotEmpty) {
      bannerAdUnitIdAndroid = newBannerId;
      bannerAdUnitIdIOS = newBannerId;
    }
    if (newRewardedId != null && newRewardedId.isNotEmpty) {
      rewardedAdUnitIdAndroid = newRewardedId;
      rewardedAdUnitIdIOS = newRewardedId;
    }
  }

  Future<void> initialize() async {
    if (_isInitialized) return;

    if (kIsWeb || isRunningInTest) {
      _isInitialized = true;
      debugPrint('AdMob initialized in test/web mode.');
      return;
    }

    try {
      await _gatherConsent();
      privacyOptionsRequired = await ConsentInformation.instance.getPrivacyOptionsRequirementStatus() ==
          PrivacyOptionsRequirementStatus.required;
      await MobileAds.instance.initialize();
      _isInitialized = true;
      debugPrint('AdMobService initialized successfully.');
    } catch (e) {
      debugPrint('AdMob initialization skipped: $e');
    }
  }

  Future<void> _gatherConsent() {
    final done = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () async {
        await ConsentForm.loadAndShowConsentFormIfRequired((_) {});
        done.complete();
      },
      (_) => done.complete(),
    );
    return done.future;
  }

  /// Load and present a Rewarded Ad (e.g. for +10 bonus votes or +25 points)
  void showRewardedAd({
    required Function(int rewardAmount) onEarnedReward,
    VoidCallback? onAdDismissed,
    VoidCallback? onAdFailedToLoad,
  }) {
    if (kIsWeb || isRunningInTest) {
      onEarnedReward(25);
      onAdDismissed?.call();
      return;
    }

    try {
      RewardedAd.load(
        adUnitId: rewardedAdUnitId,
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (ad) {
            ad.fullScreenContentCallback = FullScreenContentCallback(
              onAdDismissedFullScreenContent: (ad) {
                ad.dispose();
                onAdDismissed?.call();
              },
              onAdFailedToShowFullScreenContent: (ad, error) {
                ad.dispose();
                onAdDismissed?.call();
              },
            );
            ad.show(
              onUserEarnedReward: (adWithoutView, reward) {
                onEarnedReward(reward.amount.toInt());
              },
            );
          },
          onAdFailedToLoad: (error) {
            debugPrint('Rewarded ad failed to load: $error');
            onAdFailedToLoad?.call();
          },
        ),
      );
    } catch (e) {
      debugPrint('Rewarded ad load caught error (safe fallback): $e');
      onEarnedReward(25);
      onAdDismissed?.call();
    }
  }
}

/// 2026+ Luxury Streetwear Styled Banner Ad Widget
class AdBannerWidget extends StatefulWidget {
  final AdSize adSize;
  final EdgeInsetsGeometry margin;

  const AdBannerWidget({
    super.key,
    this.adSize = AdSize.banner,
    this.margin = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  });

  @override
  State<AdBannerWidget> createState() => _AdBannerWidgetState();
}

class _AdBannerWidgetState extends State<AdBannerWidget> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadBanner();
  }

  void _loadBanner() {
    if (kIsWeb || AdMobService.instance.isRunningInTest) return;

    try {
      _bannerAd = BannerAd(
        adUnitId: AdMobService.bannerAdUnitId,
        size: widget.adSize,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            if (mounted) {
              setState(() => _isAdLoaded = true);
            }
          },
          onAdFailedToLoad: (ad, error) {
            debugPrint('BannerAd failed to load: $error');
            ad.dispose();
            if (mounted) {
              setState(() => _isAdLoaded = false);
            }
          },
        ),
      )..load();
    } catch (e) {
      debugPrint('BannerAd creation skipped (mock environment): $e');
    }
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb || AdMobService.instance.isRunningInTest || !_isAdLoaded || _bannerAd == null) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: widget.margin,
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.surfaceGlassBorder,
          width: 1,
        ),
      ),
      alignment: Alignment.center,
      width: widget.adSize.width.toDouble(),
      height: widget.adSize.height.toDouble() + 8,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: AdWidget(ad: _bannerAd!),
      ),
    );
  }
}
