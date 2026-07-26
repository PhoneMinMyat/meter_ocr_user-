import 'package:flutter/material.dart';
import 'package:meter_user/constants/colors.dart';
import 'package:meter_user/constants/strings.dart';

class RegisterBloc extends ChangeNotifier {
  // State variables
  bool isDisposed = false;
  
  // Controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController nrcController = TextEditingController();
  final TextEditingController streetController = TextEditingController();
  final TextEditingController houseNoController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  // Dropdown selections
  String? selectedRegion;
  String? selectedTownship;
  String? selectedWard;

  // Options for Dropdowns
  final List<String> regions = [
    'Yangon Region',
    'Mandalay Region',
    'Naypyidaw Union Territory',
    'Bago Region',
    'Ayeyarwady Region',
    'Shan State',
  ];

  final List<String> townships = [
    'Kamayut',
    'Bahan',
    'Dagon',
    'Hlaing',
    'Mayangone',
    'Sanchaung',
    'Pazundaung',
    'Botataung',
  ];

  final List<String> wards = [
    'Ward 1',
    'Ward 2',
    'Ward 3',
    'Ward 4',
    'Ward 5',
    'Ward 6',
  ];

  // Occupancy Status
  String occupancyStatus = 'Owner'; // 'Owner' or 'Tenant'

  // Security Toggles
  bool isPasswordObscured = true;
  bool isConfirmPasswordObscured = true;
  bool isAgreed = false;
  bool isPhoneVerified = false;
  bool isLoading = false;

  // KYC
  String? nrcFrontName;
  String? nrcBackName;

  void onSelectRegion(String? value) {
    selectedRegion = value;
    _notifySafely();
  }

  void onSelectTownship(String? value) {
    selectedTownship = value;
    _notifySafely();
  }

  void onSelectWard(String? value) {
    selectedWard = value;
    _notifySafely();
  }

  void onSelectOccupancy(String status) {
    occupancyStatus = status;
    _notifySafely();
  }

  void onTapVerifyPhone() {
    isPhoneVerified = true;
    _notifySafely();
  }

  void onTapUploadNrcFront() {
    nrcFrontName = 'nrc_front.png';
    _notifySafely();
  }

  void onTapUploadNrcBack() {
    nrcBackName = 'nrc_back.png';
    _notifySafely();
  }

  void onTogglePasswordVisibility() {
    isPasswordObscured = !isPasswordObscured;
    _notifySafely();
  }

  void onToggleConfirmPasswordVisibility() {
    isConfirmPasswordObscured = !isConfirmPasswordObscured;
    _notifySafely();
  }

  void onToggleAgreed(bool? value) {
    isAgreed = value ?? false;
    _notifySafely();
  }

  void onTapCompleteRegistration(BuildContext context) {
    if (!isAgreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(kAgreeTermsRequired),
        ),
      );
      return;
    }

    isLoading = true;
    _notifySafely();

    Future.delayed(const Duration(seconds: 2), () {
      isLoading = false;
      _notifySafely();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(kRegistrationSuccess),
            backgroundColor: kPrimaryColor,
          ),
        );
        Navigator.pop(context);
      }
    });
  }

  void _notifySafely() {
    if (!isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    isDisposed = true;
    fullNameController.dispose();
    phoneController.dispose();
    nrcController.dispose();
    streetController.dispose();
    houseNoController.dispose();
    addressController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
