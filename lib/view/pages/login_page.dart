import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meter_user/constants/colors.dart';
import 'package:meter_user/constants/dimens.dart';
import 'package:meter_user/constants/strings.dart';
import 'package:meter_user/blocs/login_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LoginBloc>(
      create: (_) => LoginBloc(),
      child: const Scaffold(
        backgroundColor: kBackgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: kMarginLarge, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 12),
                TitleView(),
                SizedBox(height: kMarginXLarge),
                UserInputView(),
                SizedBox(height: kMarginLarge),
                ButtonView(),
                SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Title & Welcome Section
class TitleView extends StatelessWidget {
  const TitleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: kPrimaryBlue,
                borderRadius: BorderRadius.circular(kRadiusMedium),
                boxShadow: [
                  BoxShadow(
                    color: kPrimaryBlue.withValues(alpha: 0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.bolt_rounded,
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              kAppName,
              style: TextStyle(
                fontSize: kFontSizeTitle,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: kMarginXLarge),
        const Text(
          kWelcomeBack,
          style: TextStyle(
            fontSize: kFontSizeHeader,
            fontWeight: FontWeight.bold,
            color: kTextPrimaryColor,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          kSignInSubtitle,
          style: TextStyle(
            fontSize: kFontSizeMedium,
            color: kTextSecondaryColor,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

// User Input Section
class UserInputView extends StatelessWidget {
  const UserInputView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<LoginBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          kConsumerIdOrEmailLabel,
          style: TextStyle(
            fontSize: kFontSizeRegular,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: kMarginSmall),
        TextField(
          controller: bloc.idController,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(fontSize: kFontSizeMedium, color: kTextPrimaryColor),
          decoration: _inputDecoration(kConsumerIdOrEmailHint),
        ),
        const SizedBox(height: 20),
        const Text(
          kPasswordLabel,
          style: TextStyle(
            fontSize: kFontSizeRegular,
            fontWeight: FontWeight.w600,
            color: kTextDarkSlate,
          ),
        ),
        const SizedBox(height: kMarginSmall),
        Selector<LoginBloc, bool>(
          selector: (_, bloc) => bloc.isPasswordObscured,
          builder: (context, isPasswordObscured, _) {
            return TextField(
              controller: bloc.passwordController,
              obscureText: isPasswordObscured,
              style: const TextStyle(fontSize: kFontSizeMedium, color: kTextPrimaryColor),
              decoration: _inputDecoration(kPasswordHint).copyWith(
                prefixIcon: const Icon(
                  Icons.lock_outline_rounded,
                  color: kTextSecondaryColor,
                  size: 22,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordObscured
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: kTextSecondaryColor,
                    size: 22,
                  ),
                  onPressed: () => bloc.onTapVisibility(),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => bloc.onTapForgotPassword(),
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text(
              kForgotPassword,
              style: TextStyle(
                fontSize: kFontSizeRegular,
                fontWeight: FontWeight.w600,
                color: kPrimaryBlue,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Action Buttons Section
class ButtonView extends StatelessWidget {
  const ButtonView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<LoginBloc>();
    return Column(
      children: [
        Selector<LoginBloc, bool>(
          selector: (_, bloc) => bloc.isLoading,
          builder: (context, isLoading, _) {
            return SizedBox(
              width: double.infinity,
              height: kButtonHeight,
              child: ElevatedButton(
                onPressed: isLoading ? null : () => bloc.onTapSignIn(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryBlue,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shadowColor: kPrimaryBlue.withValues(alpha: 0.4),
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
                            kSignIn,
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
        const SizedBox(height: 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              kDontHaveAccount,
              style: TextStyle(
                fontSize: kFontSizeRegular,
                color: kTextSecondaryColor,
              ),
            ),
            GestureDetector(
              onTap: () => bloc.onTapRegisterNow(context),
              child: const Text(
                kRegisterNow,
                style: TextStyle(
                  fontSize: kFontSizeRegular,
                  fontWeight: FontWeight.w600,
                  color: kPrimaryBlue,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// Common InputDecoration Helper
InputDecoration _inputDecoration(String hintText) {
  return InputDecoration(
    hintText: hintText,
    hintStyle: const TextStyle(color: kTextMutedColor, fontSize: kFontSizeRegular),
    prefixIcon: const Icon(
      Icons.person_outline_rounded,
      color: kTextSecondaryColor,
      size: 22,
    ),
    filled: true,
    fillColor: kInputFillColor,
    contentPadding: const EdgeInsets.symmetric(horizontal: kInputContentPaddingH, vertical: kInputContentPaddingV),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(kRadiusMedium),
      borderSide: const BorderSide(color: kBorderLightColor, width: 1.2),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(kRadiusMedium),
      borderSide: const BorderSide(color: kPrimaryBlue, width: 1.5),
    ),
  );
}
