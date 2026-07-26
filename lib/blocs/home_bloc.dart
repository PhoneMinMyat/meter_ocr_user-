import 'package:flutter/material.dart';
import 'package:meter_user/view/pages/manual_reading_entry_page.dart';
import 'package:meter_user/view/pages/my_meter_list_page.dart';

class HomeBloc extends ChangeNotifier {
  bool isDisposed = false;

  void onTapNotification() {
    _notifySafely();
  }

  void onTapViewAllMeters(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MyMeterListPage()),
    );
  }

  void onTapMeterItem(BuildContext context, String meterNo) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ManualReadingEntryPage(meterNo: meterNo),
      ),
    );
  }

  void onTapManageDevices() {
    _notifySafely();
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
