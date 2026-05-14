import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Crashlytics Test"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            //  LOG EVENT
            ElevatedButton(
              onPressed: () {
                FirebaseCrashlytics.instance.log(
                  "User clicked log button",
                );
              },
              child: const Text("Send Log"),
            ),

            const SizedBox(height: 20),

            //  CRASH BUTTON
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                FirebaseCrashlytics.instance.log("Crash button pressed");

                // FORCE CRASH
                FirebaseCrashlytics.instance.crash();
              },
              child: const Text("Crash App"),
            ),
          ],
        ),
      ),
    );
  }
}