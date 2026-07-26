import 'package:flutter/material.dart';
import 'package:meter_user/view/pages/manual_reading_entry_page.dart';
import 'package:meter_user/view/pages/meter_box_registration_page.dart';

class MyMeterListBloc extends ChangeNotifier {
  bool isDisposed = false;

  void onTapRegisterMeter(BuildContext context) {
    _notifySafely();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MeterBoxRegistrationPage()),
    );
  }

  void onTapMeterItem(BuildContext context, String meterNo) {
    _notifySafely();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ManualReadingEntryPage(meterNo: meterNo),
      ),
    );
  }

  void _notifySafely() {
    if (!isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    isDisposed = true;
    super.dispose();
  }
}
