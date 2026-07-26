import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meter_user/blocs/meter_box_registration_bloc.dart';
import 'package:meter_user/constants/colors.dart';
import 'package:meter_user/constants/dimens.dart';
import 'package:meter_user/constants/strings.dart';

class MeterBoxRegistrationPage extends StatelessWidget {
  const MeterBoxRegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<MeterBoxRegistrationBloc>(
      create: (_) => MeterBoxRegistrationBloc(),
      child: const Scaffold(
        backgroundColor: kBackgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleView(),
                SizedBox(height: 24),
                MeterDetailsView(),
                SizedBox(height: 24),
                MeterAddressView(),
                SizedBox(height: 24),
                DocumentationView(),
                SizedBox(height: 24),
                MeterConditionView(),
                SizedBox(height: 20),
                VerificationAndSubmitView(),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Title & Top Bar Section
class TitleView extends StatelessWidget {
  const TitleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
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
          kRegisterMeterBoxTitle,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: kPrimaryColor,
          ),
        ),
      ],
    );
  }
}

// Meter Details Section (Number & Type)
class MeterDetailsView extends StatelessWidget {
  const MeterDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MeterBoxRegistrationBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Meter Number
        const Text(
          kMeterNumberLabel,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: bloc.meterNumberController,
          keyboardType: TextInputType.number,
          style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
          decoration: _inputDecoration(kMeterNumberHint),
        ),
        
        const SizedBox(height: kMarginMedium),
        
        // Meter Type
        const Text(
          kMeterTypeLabel,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: 8),
        Selector<MeterBoxRegistrationBloc, String>(
          selector: (_, bloc) => bloc.meterType,
          builder: (context, meterType, _) {
            return Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => bloc.onSelectMeterType(kDigital),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: meterType == kDigital ? kPrimaryBlue : Colors.white,
                        foregroundColor: meterType == kDigital ? Colors.white : kTextPrimaryColor,
                        elevation: meterType == kDigital ? 2 : 0,
                        side: BorderSide(
                          color: meterType == kDigital ? kPrimaryBlue : kBorderColor,
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(kRadiusMedium),
                        ),
                      ),
                      child: Text(
                        kDigital,
                        style: TextStyle(
                          fontSize: kFontSizeRegular,
                          fontWeight: meterType == kDigital ? FontWeight.bold : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => bloc.onSelectMeterType(kAnalog),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: meterType == kAnalog ? kPrimaryBlue : Colors.white,
                        foregroundColor: meterType == kAnalog ? Colors.white : kTextPrimaryColor,
                        elevation: meterType == kAnalog ? 2 : 0,
                        side: BorderSide(
                          color: meterType == kAnalog ? kPrimaryBlue : kBorderColor,
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(kRadiusMedium),
                        ),
                      ),
                      child: Text(
                        kAnalog,
                        style: TextStyle(
                          fontSize: kFontSizeRegular,
                          fontWeight: meterType == kAnalog ? FontWeight.bold : FontWeight.w500,
                        ),
                      ),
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

// Meter Box Address Section (User requested addition)
class MeterAddressView extends StatelessWidget {
  const MeterAddressView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MeterBoxRegistrationBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          kMeterBoxAddressHeader,
          style: TextStyle(
            fontSize: kFontSizeSmall,
            fontWeight: FontWeight.bold,
            color: kPrimaryColor,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 14),
        
        // Region Dropdown
        Selector<MeterBoxRegistrationBloc, String?>(
          selector: (_, bloc) => bloc.selectedRegion,
          builder: (context, selectedRegion, _) {
            return DropdownButtonFormField<String>(
              initialValue: selectedRegion,
              style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
              decoration: _inputDecoration(kSelectRegionHint),
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: kTextSecondaryColor),
              items: bloc.regions.map((region) {
                return DropdownMenuItem(
                  value: region,
                  child: Text(region),
                );
              }).toList(),
              onChanged: (value) => bloc.onSelectRegion(value),
            );
          },
        ),
        
        const SizedBox(height: 14),
        
        // Township Dropdown
        Selector<MeterBoxRegistrationBloc, String?>(
          selector: (_, bloc) => bloc.selectedTownship,
          builder: (context, selectedTownship, _) {
            return DropdownButtonFormField<String>(
              initialValue: selectedTownship,
              style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
              decoration: _inputDecoration(kSelectTownshipHint),
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: kTextSecondaryColor),
              items: bloc.townships.map((township) {
                return DropdownMenuItem(
                  value: township,
                  child: Text(township),
                );
              }).toList(),
              onChanged: (value) => bloc.onSelectTownship(value),
            );
          },
        ),
        
        const SizedBox(height: 14),
        
        // Ward Dropdown
        Selector<MeterBoxRegistrationBloc, String?>(
          selector: (_, bloc) => bloc.selectedWard,
          builder: (context, selectedWard, _) {
            return DropdownButtonFormField<String>(
              initialValue: selectedWard,
              style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
              decoration: _inputDecoration(kSelectWardHint),
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: kTextSecondaryColor),
              items: bloc.wards.map((ward) {
                return DropdownMenuItem(
                  value: ward,
                  child: Text(ward),
                );
              }).toList(),
              onChanged: (value) => bloc.onSelectWard(value),
            );
          },
        ),
        
        const SizedBox(height: 14),
        
        // Street Name & House No Row
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: bloc.streetController,
                style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
                decoration: _inputDecoration(kStreetNameHint),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: bloc.houseNoController,
                style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
                decoration: _inputDecoration(kHouseNoHint),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 14),
        
        // Detailed Address Field
        TextField(
          controller: bloc.addressController,
          maxLines: 2,
          style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
          decoration: _inputDecoration(kDetailedAddressHint),
        ),
      ],
    );
  }
}

// Required Documentation Section (Photo Upload Boxes)
class DocumentationView extends StatelessWidget {
  const DocumentationView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MeterBoxRegistrationBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          kRequiredDocumentationHeader,
          style: TextStyle(
            fontSize: kFontSizeSmall,
            fontWeight: FontWeight.bold,
            color: kTextSlate,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 14),
        
        // Front Photo Box
        Selector<MeterBoxRegistrationBloc, String?>(
          selector: (_, bloc) => bloc.frontPhotoName,
          builder: (context, frontPhotoName, _) {
            return GestureDetector(
              onTap: () => bloc.onTapUploadFrontPhoto(),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(kRadiusMedium),
                  border: Border.all(
                    color: frontPhotoName != null ? kPrimaryColor : kBorderColor,
                    width: 1.2,
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0E7FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        frontPhotoName != null ? Icons.check_circle_rounded : Icons.add_a_photo_outlined,
                        color: kPrimaryColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      frontPhotoName ?? kMeterBoxFrontPhotoTitle,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: kTextPrimaryColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      kMeterBoxFrontPhotoSubtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: kTextMutedColor,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        
        const SizedBox(height: 14),
        
        // Close-up Photo Box
        Selector<MeterBoxRegistrationBloc, String?>(
          selector: (_, bloc) => bloc.closeUpPhotoName,
          builder: (context, closeUpPhotoName, _) {
            return GestureDetector(
              onTap: () => bloc.onTapUploadCloseUpPhoto(),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(kRadiusMedium),
                  border: Border.all(
                    color: closeUpPhotoName != null ? kPrimaryColor : kBorderColor,
                    width: 1.2,
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0E7FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        closeUpPhotoName != null ? Icons.check_circle_rounded : Icons.zoom_in_rounded,
                        color: kPrimaryColor,
                        size: 26,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      closeUpPhotoName ?? kMeterUnitCloseUpTitle,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: kTextPrimaryColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      kMeterUnitCloseUpSubtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: kTextMutedColor,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// Meter Condition Section
class MeterConditionView extends StatelessWidget {
  const MeterConditionView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MeterBoxRegistrationBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          kMeterConditionLabel,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: 10),
        Selector<MeterBoxRegistrationBloc, String>(
          selector: (_, bloc) => bloc.meterCondition,
          builder: (context, meterCondition, _) {
            return Container(
              height: 48,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: kBorderLightColor.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(kRadiusMedium),
              ),
              child: Row(
                children: [
                  _buildConditionSegment(
                    context: context,
                    label: kConditionGood,
                    isSelected: meterCondition == kConditionGood,
                    onTap: () => bloc.onSelectMeterCondition(kConditionGood),
                  ),
                  _buildConditionSegment(
                    context: context,
                    label: kConditionOld,
                    isSelected: meterCondition == kConditionOld,
                    onTap: () => bloc.onSelectMeterCondition(kConditionOld),
                  ),
                  _buildConditionSegment(
                    context: context,
                    label: kConditionDamaged,
                    isSelected: meterCondition == kConditionDamaged,
                    onTap: () => bloc.onSelectMeterCondition(kConditionDamaged),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildConditionSegment({
    required BuildContext context,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? kPrimaryColor : kTextSecondaryColor,
            ),
          ),
        ),
      ),
    );
  }
}

// Verification Card & Submit Button Section
class VerificationAndSubmitView extends StatelessWidget {
  const VerificationAndSubmitView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MeterBoxRegistrationBloc>();
    return Column(
      children: [
        // Address Verification Checkbox Card
        Selector<MeterBoxRegistrationBloc, bool>(
          selector: (_, bloc) => bloc.isAddressConfirmed,
          builder: (context, isAddressConfirmed, _) {
            return Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kApplianceCardBg,
                borderRadius: BorderRadius.circular(kRadiusMedium),
                border: Border.all(color: kBorderColor, width: 1),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: isAddressConfirmed,
                      activeColor: kPrimaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      side: const BorderSide(color: kBorderColor, width: 1.5),
                      onChanged: (val) => bloc.onToggleAddressConfirmed(val),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          kVerifyAccountAddressTitle,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: kTextPrimaryColor,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          kVerifyAccountAddressDesc,
                          style: TextStyle(
                            fontSize: 12,
                            color: kTextSlate,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        
        const SizedBox(height: 24),
        
        // Submit Button (Pill Shape)
        Selector<MeterBoxRegistrationBloc, bool>(
          selector: (_, bloc) => bloc.isLoading,
          builder: (context, isLoading, _) {
            return SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: isLoading ? null : () => bloc.onTapSubmitMeter(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  foregroundColor: Colors.white,
                  elevation: 3,
                  shadowColor: kPrimaryColor.withValues(alpha: 0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26), // Pill shape as UI image
                  ),
                ),
                child: isLoading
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
                            kVerifyAndSubmitMeter,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.2,
                            ),
                          ),
                          SizedBox(width: 10),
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
      ],
    );
  }
}

// Common InputDecoration Helper
InputDecoration _inputDecoration(String hintText) {
  return InputDecoration(
    hintText: hintText,
    hintStyle: const TextStyle(color: kTextMutedColor, fontSize: kFontSizeRegular),
    filled: true,
    fillColor: kInputFillColor,
    contentPadding: const EdgeInsets.symmetric(horizontal: kInputContentPaddingH, vertical: kInputContentPaddingV),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(kRadiusMedium),
      borderSide: const BorderSide(color: kBorderColor, width: 1.2),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(kRadiusMedium),
      borderSide: const BorderSide(color: kPrimaryColor, width: 1.5),
    ),
  );
}
