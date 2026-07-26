import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meter_user/blocs/manual_reading_entry_bloc.dart';
import 'package:meter_user/constants/colors.dart';
import 'package:meter_user/constants/dimens.dart';
import 'package:meter_user/constants/strings.dart';

class ManualReadingEntryPage extends StatelessWidget {
  final String? meterNo;
  const ManualReadingEntryPage({super.key, this.meterNo});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ManualReadingEntryBloc>(
      create: (_) => ManualReadingEntryBloc(meterNo: meterNo),
      child: const Scaffold(
        backgroundColor: kBackgroundColor,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
                child: TitleView(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: [
                      OcrStatusBannerView(),
                      SizedBox(height: 18),
                      MeterPhotoView(),
                      SizedBox(height: 20),
                      ReadingInputView(),
                      SizedBox(height: 20),
                      InfoCardsView(),
                      SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(20.0),
                child: SubmitButtonView(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Title & App Bar Section (Back Arrow + Title + Flashlight)
class TitleView extends StatelessWidget {
  const TitleView({super.key});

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
                color: kPrimaryColor,
                size: 24,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
            const SizedBox(width: 14),
            const Text(
              kManualReadingEntryTitle,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.flashlight_on_outlined,
            color: kPrimaryColor,
            size: 24,
          ),
          tooltip: 'Toggle Flashlight',
        ),
      ],
    );
  }
}

// OCR Status Banner View (Warning Orange when failed, Success Green when detected)
class OcrStatusBannerView extends StatelessWidget {
  const OcrStatusBannerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<ManualReadingEntryBloc, bool>(
      selector: (_, bloc) => bloc.isOcrFailed,
      builder: (context, isOcrFailed, _) {
        if (isOcrFailed) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: kWarningBgColor,
              borderRadius: BorderRadius.circular(kRadiusMedium),
              border: const Border(
                left: BorderSide(color: kWarningBorderColor, width: 4),
              ),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  color: kWarningBorderColor,
                  size: 22,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kOcrSyncFailedTitle,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: kWarningTextColor,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        kOcrSyncFailedDesc,
                        style: TextStyle(
                          fontSize: 13,
                          color: kWarningTextColor,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        } else {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: kSuccessBgColor,
              borderRadius: BorderRadius.circular(kRadiusMedium),
              border: const Border(
                left: BorderSide(color: kSuccessBorderColor, width: 4),
              ),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle_outline_rounded,
                  color: kSuccessBorderColor,
                  size: 22,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kOcrSyncSuccessTitle,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: kSuccessTextColor,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        kOcrSyncSuccessDesc,
                        style: TextStyle(
                          fontSize: 13,
                          color: kSuccessTextColor,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}

// Meter Photo Container View (Supports real camera/gallery photo display & OCR scanning)
class MeterPhotoView extends StatelessWidget {
  const MeterPhotoView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ManualReadingEntryBloc>();
    return Selector<ManualReadingEntryBloc, String?>(
      selector: (_, bloc) => bloc.capturedImagePath,
      builder: (context, capturedImagePath, _) {
        return Selector<ManualReadingEntryBloc, bool>(
          selector: (_, bloc) => bloc.isScanningOcr,
          builder: (context, isScanningOcr, _) {
            return GestureDetector(
              onTap: () => bloc.onTapSelectPhotoSource(context),
              child: Container(
                height: 190,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(kRadiusLarge),
                  border: Border.all(color: kBorderColor, width: 1),
                ),
                child: Stack(
                  children: [
                    // Display Captured Photo or Artwork Fallback
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(kRadiusLarge),
                        child: capturedImagePath != null
                            ? Image.file(
                                File(capturedImagePath),
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              )
                            : Container(
                                color: const Color(0xFF334155),
                                child: Center(
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF0F172A),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: const Color(0xFF64748B), width: 2),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.electric_meter_rounded,
                                          color: Colors.white70,
                                          size: 32,
                                        ),
                                        const SizedBox(height: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF94A3B8),
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: const Text(
                                            '58429.7',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF0F172A),
                                              letterSpacing: 4,
                                              fontFamily: 'monospace',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                      ),
                    ),
                    
                    // Scanning OCR Processing Overlay
                    if (isScanningOcr)
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(kRadiusLarge),
                          child: Container(
                            color: Colors.black.withValues(alpha: 0.7),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                                SizedBox(height: 12),
                                Text(
                                  'AI Scanning Meter Reading...',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                    // Dark Bottom Gradient Overlay with Serial No
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(kRadiusLarge)),
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withValues(alpha: 0.8),
                              Colors.black.withValues(alpha: 0.2),
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              kMeterSerialNoHeader,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.white70,
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              bloc.meterSerialNo,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    // Camera / Take Photo Trigger Button
                    Positioned(
                      top: 12,
                      right: 12,
                      child: InkWell(
                        onTap: () => bloc.onTapSelectPhotoSource(context),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: kPrimaryColor,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.camera_alt_rounded,
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                capturedImagePath != null ? kRetakePhotoButton : kTakePhotoButton,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// Current Meter Reading Input Field View (Controlled by OCR State)
class ReadingInputView extends StatelessWidget {
  const ReadingInputView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ManualReadingEntryBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          kCurrentMeterReadingLabel,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: 8),
        
        // Input Box (Enabled when OCR Failed, Read-only when OCR Success)
        Selector<ManualReadingEntryBloc, bool>(
          selector: (_, bloc) => bloc.isOcrFailed,
          builder: (context, isOcrFailed, _) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isOcrFailed ? Colors.white : kApplianceCardBg,
                borderRadius: BorderRadius.circular(kRadiusMedium),
                border: Border.all(
                  color: isOcrFailed ? kBorderColor : kPrimaryColor.withValues(alpha: 0.5),
                  width: isOcrFailed ? 1.2 : 1.5,
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.bolt_rounded,
                    color: kTextMutedColor,
                    size: 26,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: TextField(
                      controller: bloc.readingController,
                      enabled: isOcrFailed, // Editable ONLY if OCR Failed!
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: isOcrFailed ? kTextPrimaryColor : kPrimaryColor,
                        letterSpacing: 8,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        
        const SizedBox(height: 8),
        
        // Subtext Row
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              kEnterLeadingZerosHint,
              style: TextStyle(
                fontSize: 12,
                color: kTextSecondaryColor,
              ),
            ),
            Text(
              kKwh,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 14),
        
        // Interactive Toggle Bar to Demo Both OCR Success & Fail Flows
        Selector<ManualReadingEntryBloc, bool>(
          selector: (_, bloc) => bloc.isOcrFailed,
          builder: (context, isOcrFailed, _) {
            return Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => bloc.setOcrFailed(),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: isOcrFailed ? kWarningBorderColor : kBorderColor,
                        width: 1.2,
                      ),
                      backgroundColor: isOcrFailed ? kWarningBgColor : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      kSimulateOcrFail,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: kWarningTextColor),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => bloc.setOcrSuccess('018432'),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: !isOcrFailed ? kSuccessBorderColor : kBorderColor,
                        width: 1.2,
                      ),
                      backgroundColor: !isOcrFailed ? kSuccessBgColor : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      kSimulateOcrSuccess,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: kSuccessTextColor),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

// Information Cards View (What is a reading? & Manual Review)
class InfoCardsView extends StatelessWidget {
  const InfoCardsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Card 1: What is a reading?
        _buildInfoCard(
          icon: Icons.info_outline_rounded,
          iconColor: kPrimaryColor,
          title: kWhatIsReadingTitle,
          description: kWhatIsReadingDesc,
        ),
        
        const SizedBox(height: 12),
        
        // Card 2: Manual Review
        _buildInfoCard(
          icon: Icons.verified_user_outlined,
          iconColor: kPrimaryColor,
          title: kManualReviewTitle,
          description: kManualReviewDesc,
        ),
      ],
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kApplianceCardBg,
        borderRadius: BorderRadius.circular(kRadiusMedium),
        border: Border.all(color: kBorderLightColor, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: iconColor,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: kTextPrimaryColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: kTextSecondaryColor,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Bottom Action Section (Submit for Review Pill Button & Security Subtext)
class SubmitButtonView extends StatelessWidget {
  const SubmitButtonView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ManualReadingEntryBloc>();
    return Column(
      children: [
        Selector<ManualReadingEntryBloc, bool>(
          selector: (_, bloc) => bloc.isSubmitting,
          builder: (context, isSubmitting, _) {
            return SizedBox(
              width: double.infinity,
              height: kButtonHeight,
              child: ElevatedButton(
                onPressed: isSubmitting ? null : () => bloc.onTapSubmitForReview(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  foregroundColor: Colors.white,
                  elevation: 3,
                  shadowColor: kPrimaryColor.withValues(alpha: 0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26), // Pill shape as UI image
                  ),
                ),
                child: isSubmitting
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            kSubmitForReview,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.2,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.send_rounded,
                            size: 18,
                          ),
                        ],
                      ),
              ),
            );
          },
        ),
        
        const SizedBox(height: 10),
        
        // Security Lock Subtext
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock_outline_rounded,
              color: kTextSecondaryColor,
              size: 14,
            ),
            SizedBox(width: 6),
            Text(
              kSecureEncryptionActive,
              style: TextStyle(
                fontSize: 12,
                color: kTextSecondaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
