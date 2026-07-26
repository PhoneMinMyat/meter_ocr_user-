import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meter_user/constants/colors.dart';
import 'package:meter_user/constants/dimens.dart';
import 'package:meter_user/constants/strings.dart';
import 'package:meter_user/blocs/register_bloc.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<RegisterBloc>(
      create: (_) => RegisterBloc(),
      child: const Scaffold(
        backgroundColor: kBackgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleView(),
                SizedBox(height: kMarginLarge),
                PersonalInfoView(),
                SizedBox(height: 28),
                ServiceAddressView(),
                SizedBox(height: 28),
                OccupancyStatusView(),
                SizedBox(height: 28),
                KycView(),
                SizedBox(height: 28),
                AccountSecurityView(),
                SizedBox(height: kMarginLarge),
                TermsAndButtonView(),
                SizedBox(height: kMarginLarge),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // App Header Bar
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.bolt_rounded,
                  color: kPrimaryColor,
                  size: 24,
                ),
                SizedBox(width: 6),
                Text(
                  kBrandEnergyHub,
                  style: TextStyle(
                    fontSize: kFontSizeLarge,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryColor,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
            Text(
              kAccountRegistration,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: kPrimaryColor,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 28),
        
        // Page Title & Subtitle
        const Text(
          kCreateAccount,
          style: TextStyle(
            fontSize: kFontSizeHeader,
            fontWeight: FontWeight.bold,
            color: kTextPrimaryColor,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          kRegisterSubtitle,
          style: TextStyle(
            fontSize: kFontSizeRegular,
            color: kTextSecondaryColor,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

// Personal Information Section
class PersonalInfoView extends StatelessWidget {
  const PersonalInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RegisterBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          kPersonalInformationHeader,
          style: TextStyle(
            fontSize: kFontSizeSmall,
            fontWeight: FontWeight.bold,
            color: kPrimaryColor,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 14),
        
        // Full Name
        const Text(
          kFullNameLabel,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: bloc.fullNameController,
          style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
          decoration: _inputDecoration(kFullNameHint),
        ),
        
        const SizedBox(height: kMarginMedium),
        
        // Phone Number
        const Text(
          kPhoneNumberLabel,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: bloc.phoneController,
                keyboardType: TextInputType.phone,
                style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
                decoration: _inputDecoration(kPhoneNumberHint),
              ),
            ),
            const SizedBox(width: 10),
            Selector<RegisterBloc, bool>(
              selector: (_, bloc) => bloc.isPhoneVerified,
              builder: (context, isPhoneVerified, _) {
                return SizedBox(
                  height: 48,
                  child: InkWell(
                    onTap: isPhoneVerified ? null : () => bloc.onTapVerifyPhone(),
                    borderRadius: BorderRadius.circular(kRadiusMedium),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      decoration: BoxDecoration(
                        color: isPhoneVerified ? kBorderLightColor : kBadgeGreenBg,
                        borderRadius: BorderRadius.circular(kRadiusMedium),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        isPhoneVerified ? kVerified : kVerify,
                        style: TextStyle(
                          fontSize: kFontSizeRegular,
                          fontWeight: FontWeight.w600,
                          color: isPhoneVerified ? kTextSecondaryColor : kBadgeGreenText,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        
        const SizedBox(height: kMarginMedium),
        
        // NRC Number
        const Text(
          kNrcNumberLabel,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: bloc.nrcController,
          style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
          decoration: _inputDecoration(kNrcNumberHint),
        ),
      ],
    );
  }
}

// Service Address Section
class ServiceAddressView extends StatelessWidget {
  const ServiceAddressView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RegisterBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          kServiceAddressHeader,
          style: TextStyle(
            fontSize: kFontSizeSmall,
            fontWeight: FontWeight.bold,
            color: kPrimaryColor,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 14),
        
        // Region Dropdown
        Selector<RegisterBloc, String?>(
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
        Selector<RegisterBloc, String?>(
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
        Selector<RegisterBloc, String?>(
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
          maxLines: 3,
          style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
          decoration: _inputDecoration(kDetailedAddressHint),
        ),
      ],
    );
  }
}

// Occupancy Status Section
class OccupancyStatusView extends StatelessWidget {
  const OccupancyStatusView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RegisterBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          kOccupancyStatusHeader,
          style: TextStyle(
            fontSize: kFontSizeSmall,
            fontWeight: FontWeight.bold,
            color: kPrimaryColor,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 14),
        Selector<RegisterBloc, String>(
          selector: (_, bloc) => bloc.occupancyStatus,
          builder: (context, occupancyStatus, _) {
            return Container(
              height: 48,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: kBorderLightColor.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(kRadiusMedium),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => bloc.onSelectOccupancy(kOwner),
                      child: Container(
                        decoration: BoxDecoration(
                          color: occupancyStatus == kOwner ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(9),
                          boxShadow: occupancyStatus == kOwner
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
                          kOwner,
                          style: TextStyle(
                            fontSize: kFontSizeRegular,
                            fontWeight: occupancyStatus == kOwner ? FontWeight.bold : FontWeight.w500,
                            color: occupancyStatus == kOwner ? kPrimaryColor : kTextSecondaryColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => bloc.onSelectOccupancy(kTenant),
                      child: Container(
                        decoration: BoxDecoration(
                          color: occupancyStatus == kTenant ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(9),
                          boxShadow: occupancyStatus == kTenant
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
                          kTenant,
                          style: TextStyle(
                            fontSize: kFontSizeRegular,
                            fontWeight: occupancyStatus == kTenant ? FontWeight.bold : FontWeight.w500,
                            color: occupancyStatus == kTenant ? kPrimaryColor : kTextSecondaryColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

// Identity Verification (KYC) Section
class KycView extends StatelessWidget {
  const KycView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RegisterBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          kIdentityVerificationHeader,
          style: TextStyle(
            fontSize: kFontSizeSmall,
            fontWeight: FontWeight.bold,
            color: kPrimaryColor,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: Selector<RegisterBloc, String?>(
                selector: (_, bloc) => bloc.nrcFrontName,
                builder: (context, nrcFrontName, _) {
                  return GestureDetector(
                    onTap: () => bloc.onTapUploadNrcFront(),
                    child: Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(kRadiusMedium),
                        border: Border.all(
                          color: nrcFrontName != null ? kPrimaryColor : kBorderColor,
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            nrcFrontName != null ? Icons.check_circle_rounded : Icons.camera_alt_outlined,
                            color: nrcFrontName != null ? kPrimaryColor : kTextSecondaryColor,
                            size: 26,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            nrcFrontName ?? kNrcFront,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: nrcFrontName != null ? kPrimaryColor : kTextSlate,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Selector<RegisterBloc, String?>(
                selector: (_, bloc) => bloc.nrcBackName,
                builder: (context, nrcBackName, _) {
                  return GestureDetector(
                    onTap: () => bloc.onTapUploadNrcBack(),
                    child: Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(kRadiusMedium),
                        border: Border.all(
                          color: nrcBackName != null ? kPrimaryColor : kBorderColor,
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            nrcBackName != null ? Icons.check_circle_rounded : Icons.upload_file_outlined,
                            color: nrcBackName != null ? kPrimaryColor : kTextSecondaryColor,
                            size: 26,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            nrcBackName ?? kNrcBack,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: nrcBackName != null ? kPrimaryColor : kTextSlate,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Account Security Section
class AccountSecurityView extends StatelessWidget {
  const AccountSecurityView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RegisterBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          kAccountSecurityHeader,
          style: TextStyle(
            fontSize: kFontSizeSmall,
            fontWeight: FontWeight.bold,
            color: kPrimaryColor,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 14),
        
        // Password Field
        const Text(
          kPasswordLabel,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: 6),
        Selector<RegisterBloc, bool>(
          selector: (_, bloc) => bloc.isPasswordObscured,
          builder: (context, isPasswordObscured, _) {
            return TextField(
              controller: bloc.passwordController,
              obscureText: isPasswordObscured,
              style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
              decoration: _inputDecoration(kEnterStrongPasswordHint).copyWith(
                prefixIcon: const Icon(
                  Icons.lock_outline_rounded,
                  color: kTextSecondaryColor,
                  size: 20,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordObscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: kTextSecondaryColor,
                    size: 20,
                  ),
                  onPressed: () => bloc.onTogglePasswordVisibility(),
                ),
              ),
            );
          },
        ),
        
        const SizedBox(height: kMarginMedium),
        
        // Confirm Password Field
        const Text(
          kConfirmPasswordLabel,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: 6),
        Selector<RegisterBloc, bool>(
          selector: (_, bloc) => bloc.isConfirmPasswordObscured,
          builder: (context, isConfirmPasswordObscured, _) {
            return TextField(
              controller: bloc.confirmPasswordController,
              obscureText: isConfirmPasswordObscured,
              style: const TextStyle(fontSize: kFontSizeRegular, color: kTextPrimaryColor),
              decoration: _inputDecoration(kRepeatPasswordHint).copyWith(
                prefixIcon: const Icon(
                  Icons.lock_outline_rounded,
                  color: kTextSecondaryColor,
                  size: 20,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    isConfirmPasswordObscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: kTextSecondaryColor,
                    size: 20,
                  ),
                  onPressed: () => bloc.onToggleConfirmPasswordVisibility(),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// Terms Checkbox & Action Button Section
class TermsAndButtonView extends StatelessWidget {
  const TermsAndButtonView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RegisterBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Checkbox & Text Row
        Selector<RegisterBloc, bool>(
          selector: (_, bloc) => bloc.isAgreed,
          builder: (context, isAgreed, _) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(
                    value: isAgreed,
                    activeColor: kPrimaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    side: const BorderSide(color: kBorderColor, width: 1.5),
                    onChanged: (value) => bloc.onToggleAgreed(value),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 13, color: kTextSlate, height: 1.4),
                      children: [
                        const TextSpan(text: kIAgreeToThe),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.baseline,
                          baseline: TextBaseline.alphabetic,
                          child: GestureDetector(
                            onTap: () {},
                            child: const Text(
                              kTermsAndConditions,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: kPrimaryColor,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),
                        const TextSpan(
                          text: kAndAuthorizeEnergyHub,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        
        const SizedBox(height: kMarginLarge),
        
        // Complete Registration Button
        Selector<RegisterBloc, bool>(
          selector: (_, bloc) => bloc.isLoading,
          builder: (context, isLoading, _) {
            return SizedBox(
              width: double.infinity,
              height: kButtonHeight,
              child: ElevatedButton(
                onPressed: isLoading ? null : () => bloc.onTapCompleteRegistration(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shadowColor: kPrimaryColor.withValues(alpha: 0.35),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(kRadiusMedium),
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
                            kCompleteRegistration,
                            style: TextStyle(
                              fontSize: kFontSizeMedium,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.2,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 20,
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
