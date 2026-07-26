import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meter_user/blocs/my_meter_list_bloc.dart';
import 'package:meter_user/constants/colors.dart';
import 'package:meter_user/constants/dimens.dart';
import 'package:meter_user/constants/strings.dart';

class MyMeterListPage extends StatelessWidget {
  const MyMeterListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<MyMeterListBloc>(
      create: (_) => MyMeterListBloc(),
      child: const Scaffold(
        backgroundColor: kBackgroundColor,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: kMarginMedium,
                  vertical: kMarginSmall,
                ),
                child: AppBarView(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: kMarginMedium,
                    vertical: kMarginSmall,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeaderSectionView(),
                      SizedBox(height: kMarginMedium),
                      MeterCardListView(),
                      SizedBox(height: kMarginMedium),
                      RegisterMeterBoxCardView(),
                      SizedBox(height: kMarginLarge),
                    ],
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

// App Bar Header View
class AppBarView extends StatelessWidget {
  const AppBarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: kTextPrimaryColor,
                size: 24,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
            const SizedBox(width: kMarginMedium),
            const Text(
              kMyMeterListTitle,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.account_circle_outlined,
            color: kTextPrimaryColor,
            size: 28,
          ),
        ),
      ],
    );
  }
}

// Header Section View ("Your Registered Meters" & Badge)
class HeaderSectionView extends StatelessWidget {
  const HeaderSectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          kYourRegisteredMeters,
          style: TextStyle(
            fontSize: kFontSizeLarge,
            fontWeight: FontWeight.bold,
            color: kTextPrimaryColor,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: kPillBadgeBgColor,
            borderRadius: BorderRadius.circular(kRadiusPill),
          ),
          child: const Text(
            kTwoTotal,
            style: TextStyle(
              fontSize: kFontSizeSmall,
              fontWeight: FontWeight.w600,
              color: kPillBadgeTextColor,
            ),
          ),
        ),
      ],
    );
  }
}

// Meter Card List View
class MeterCardListView extends StatelessWidget {
  const MeterCardListView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        MeterCardItemView(
          meterId: '104921',
          meterName: kDigitalMeter,
          lastReading: '1,240',
          usagePeriod: 'Aug 2023',
          status: kActiveVerified,
        ),
      ],
    );
  }
}

// Single Meter Card Item View
class MeterCardItemView extends StatelessWidget {
  final String meterId;
  final String meterName;
  final String lastReading;
  final String usagePeriod;
  final String status;

  const MeterCardItemView({
    super.key,
    required this.meterId,
    required this.meterName,
    required this.lastReading,
    required this.usagePeriod,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MyMeterListBloc>();
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(kRadiusLarge),
        border: Border.all(color: kBorderLightColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(kRadiusLarge),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: kMeterStripeWidth,
                color: kMeterCardStripeColor,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(kMarginMedium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$kMeterIdPrefix$meterId',
                            style: const TextStyle(
                              fontSize: kFontSizeSmall,
                              fontWeight: FontWeight.bold,
                              color: kTextMutedColor,
                              letterSpacing: 0.5,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: kBadgeGreenBg,
                              borderRadius: BorderRadius.circular(kRadiusPill),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.verified,
                                  size: 14,
                                  color: kBadgeGreenText,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  status,
                                  style: const TextStyle(
                                    fontSize: kFontSizeSmall,
                                    fontWeight: FontWeight.w600,
                                    color: kBadgeGreenText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        meterName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: kTextPrimaryColor,
                        ),
                      ),
                      const SizedBox(height: kMarginMedium),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: kStatsCardBgColor,
                                borderRadius: BorderRadius.circular(kRadiusMedium),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    kLastReading,
                                    style: TextStyle(
                                      fontSize: kFontSizeSmall,
                                      fontWeight: FontWeight.w600,
                                      color: kTextSecondaryColor,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    lastReading,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: kPrimaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: kStatsCardBgColor,
                                borderRadius: BorderRadius.circular(kRadiusMedium),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    kUsagePeriod,
                                    style: TextStyle(
                                      fontSize: kFontSizeSmall,
                                      fontWeight: FontWeight.w600,
                                      color: kTextSecondaryColor,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    usagePeriod,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: kTextPrimaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: kMarginMedium),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () => bloc.onTapMeterItem(context, meterId),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kPrimaryColor,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(kRadiusMedium),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.camera_alt_outlined,
                                color: Colors.white,
                                size: 20,
                              ),
                              SizedBox(width: 8),
                              Text(
                                kScanReadingNow,
                                style: TextStyle(
                                  fontSize: kFontSizeMedium,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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

// Register New Meter Box Card View (Dashed Border)
class RegisterMeterBoxCardView extends StatelessWidget {
  const RegisterMeterBoxCardView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MyMeterListBloc>();
    return GestureDetector(
      onTap: () => bloc.onTapRegisterMeter(context),
      child: CustomPaint(
        painter: DashedRectPainter(
          color: kDashedBorderColor,
          strokeWidth: 1.5,
          gap: 6.0,
          radius: kRadiusLarge,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            vertical: kMarginXLarge,
            horizontal: kMarginMedium,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(kRadiusLarge),
          ),
          child: Column(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: kPlusCircleIconBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.add,
                  color: kTextDarkSlate,
                  size: 24,
                ),
              ),
              const SizedBox(height: kMarginMedium),
              const Text(
                kRegisterNewMeterBox,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kTextPrimaryColor,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                kAddUtilityPointSubtitle,
                style: TextStyle(
                  fontSize: kFontSizeRegular,
                  color: kTextSecondaryColor,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom Painter for Dashed Rectangle Border
class DashedRectPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;
  final double radius;

  DashedRectPainter({
    required this.color,
    this.strokeWidth = 1.5,
    this.gap = 5.0,
    this.radius = kRadiusLarge,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );

    final Path path = Path()..addRRect(rrect);
    final Path dashPath = Path();

    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        dashPath.addPath(
          metric.extractPath(distance, distance + gap),
          Offset.zero,
        );
        distance += gap * 2;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant DashedRectPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.gap != gap ||
        oldDelegate.radius != radius;
  }
}
