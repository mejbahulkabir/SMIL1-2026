import 'package:flutter/material.dart';
import 'package:in_app_update/in_app_update.dart';

class InAppUpdateScreen extends StatefulWidget {
  const InAppUpdateScreen({super.key});

  @override
  _InAppUpdateScreenState createState() => _InAppUpdateScreenState();
}

class _InAppUpdateScreenState extends State<InAppUpdateScreen> {
  AppUpdateInfo? _updateInfo;
  bool flexibleUpdateAvailable = false;

  @override
  void initState() {
    super.initState();
    checkForUpdate();
  }

  // Check if update is available
  Future<void> checkForUpdate() async {
    try {
      AppUpdateInfo info = await InAppUpdate.checkForUpdate();
      setState(() {
        _updateInfo = info;
      });

      if (info.updateAvailability == UpdateAvailability.updateAvailable) {
        // Immediate update
        InAppUpdate.performImmediateUpdate()
            .catchError((e) => print("Update failed: $e"));

        // OR Flexible update
        // InAppUpdate.startFlexibleUpdate().then((_) {
        //   InAppUpdate.completeFlexibleUpdate();
        // });
      }
    } catch (e) {
      print("Error checking for update: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("In-App Update")),
      body: Center(
        child: ElevatedButton(
          onPressed: checkForUpdate,
          child: const Text("Check for Update"),
        ),
      ),
    );
  }
}
