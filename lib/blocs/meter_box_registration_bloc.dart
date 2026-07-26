import 'package:flutter/material.dart';
import 'package:meter_user/constants/colors.dart';
import 'package:meter_user/constants/strings.dart';

class MeterBoxRegistrationBloc extends ChangeNotifier {
  bool isDisposed = false;

  // Controllers
  final TextEditingController meterNumberController = TextEditingController();
  final TextEditingController streetController = TextEditingController();
  final TextEditingController houseNoController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  // Meter Type
  String meterType = kDigital; // 'Digital' or 'Analog'

  // Meter Address Dropdowns
  String? selectedRegion;
  String? selectedTownship;
  String? selectedWard;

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

  // Documentation Uploads
  String? frontPhotoName;
  String? closeUpPhotoName;

  // Meter Condition
  String meterCondition = kConditionGood; // 'Good', 'Old', 'Damaged'

  // Address Confirmation Checkbox
  bool isAddressConfirmed = false;
  bool isLoading = false;

  void onSelectMeterType(String type) {
    meterType = type;
    _notifySafely();
  }

  void onSelectRegion(String? val) {
    selectedRegion = val;
    _notifySafely();
  }

  void onSelectTownship(String? val) {
    selectedTownship = val;
    _notifySafely();
  }

  void onSelectWard(String? val) {
    selectedWard = val;
    _notifySafely();
  }

  void onTapUploadFrontPhoto() {
    frontPhotoName = 'meter_front.jpg';
    _notifySafely();
  }

  void onTapUploadCloseUpPhoto() {
    closeUpPhotoName = 'meter_closeup.jpg';
    _notifySafely();
  }

  void onSelectMeterCondition(String condition) {
    meterCondition = condition;
    _notifySafely();
  }

  void onToggleAddressConfirmed(bool? val) {
    isAddressConfirmed = val ?? false;
    _notifySafely();
  }

  void onTapSubmitMeter(BuildContext context) {
    if (!isAddressConfirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(kConfirmAddressRequired),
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
            content: Text(kMeterRegistrationSuccess),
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
    meterNumberController.dispose();
    streetController.dispose();
    houseNoController.dispose();
    addressController.dispose();
    super.dispose();
  }
}
