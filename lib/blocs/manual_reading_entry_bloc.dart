import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meter_user/constants/colors.dart';
import 'package:meter_user/constants/strings.dart';

class ManualReadingEntryBloc extends ChangeNotifier {
  bool isDisposed = false;
  final ImagePicker _picker = ImagePicker();

  final TextEditingController readingController = TextEditingController(text: '018432');
  String meterSerialNo = kDefaultMeterSerialNo;

  String? capturedImagePath;
  bool hasPhoto = true;
  bool isScanningOcr = false;
  bool isOcrFailed = true; // Set to true initially as shown in user UI image
  bool isSubmitting = false;

  ManualReadingEntryBloc({String? meterNo}) {
    if (meterNo != null && meterNo.isNotEmpty) {
      meterSerialNo = meterNo;
    }
  }

  void onTapSelectPhotoSource(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomSheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: kBorderColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Capture Meter Reading',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kTextPrimaryColor,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: kPrimaryColor.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.camera_alt_rounded, color: kPrimaryColor),
                  ),
                  title: const Text('Take Photo with Camera', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: const Text('Capture direct photo of physical meter'),
                  onTap: () {
                    Navigator.pop(bottomSheetContext);
                    takePhoto(ImageSource.camera);
                  },
                ),
                const Divider(),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: kPrimaryColor.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.photo_library_rounded, color: kPrimaryColor),
                  ),
                  title: const Text('Choose from Gallery', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: const Text('Select existing photo of meter display'),
                  onTap: () {
                    Navigator.pop(bottomSheetContext);
                    takePhoto(ImageSource.gallery);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> takePhoto(ImageSource source) async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: source,
        imageQuality: 85,
      );
      if (photo != null) {
        capturedImagePath = photo.path;
        hasPhoto = true;
        isScanningOcr = true;
        _notifySafely();

        // Simulate backend OCR processing on the captured photo
        await Future.delayed(const Duration(milliseconds: 1500));
        isScanningOcr = false;
        _notifySafely();
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }
  }

  void onTapRetakePhoto(BuildContext context) {
    onTapSelectPhotoSource(context);
  }

  void setOcrSuccess(String detectedValue) {
    isOcrFailed = false;
    readingController.text = detectedValue;
    _notifySafely();
  }

  void setOcrFailed() {
    isOcrFailed = true;
    _notifySafely();
  }

  void onTapSubmitForReview(BuildContext context) {
    if (readingController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid meter reading.'),
        ),
      );
      return;
    }

    isSubmitting = true;
    _notifySafely();

    Future.delayed(const Duration(seconds: 2), () {
      isSubmitting = false;
      _notifySafely();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(kReadingSubmittedSuccess),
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
    readingController.dispose();
    super.dispose();
  }
}
