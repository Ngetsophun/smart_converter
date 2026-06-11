// import 'package:flutter/material.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
//
// class AdsMobPage extends StatefulWidget {
//   const AdsMobPage({super.key});
//
//   @override
//   State<AdsMobPage> createState() => _AdsMobPageState();
// }
//
// class _AdsMobPageState extends State<AdsMobPage> {
//   BannerAd? _bannerAd;
//   bool _isLoaded = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadBannerAd();
//   }
//
//   void _loadBannerAd() {
//     _bannerAd = BannerAd(
//       adUnitId: BannerAd.testAdUnitId, // Test Ad
//       size: AdSize.banner,
//       request: const AdRequest(),
//       listener: BannerAdListener(
//         onAdLoaded: (ad) {
//           setState(() {
//             _isLoaded = true;
//           });
//         },
//         onAdFailedToLoad: (ad, error) {
//           ad.dispose();
//           debugPrint('Banner failed to load: $error');
//         },
//       ),
//     );
//
//     _bannerAd!.load();
//   }
//
//   @override
//   void dispose() {
//     _bannerAd?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 80,
//       child: _isLoaded && _bannerAd != null
//           ? AdWidget(ad: _bannerAd!)
//           : const Center(
//         child: CircularProgressIndicator(),
//       ),
//     );
//   }
// }