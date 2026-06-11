import 'package:flutter/material.dart';
import 'package:smart_converter/ads_mob_page/widget/adsense_widget.dart';

class AdsMobPage extends StatelessWidget {
  const AdsMobPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: const BoxDecoration(
        color: Color(0xFF111827),
        border: Border(
          top: BorderSide(
            color: Color(0xFF374151),
            width: 1,
          ),
        ),
      ),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFF374151),
            ),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.campaign_outlined,
                color: Colors.orange,
                size: 24,
              ),
              const SizedBox(width: 12),

              const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sponsored',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                    ),
                  ),
                  Text(
                    'Advertisement',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B1220),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const AdSenseWidget(
                    adSlot: '5882886216', // Your AdSense Ad Slot ID
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}