import 'package:flutter/material.dart';
import 'employee_view.dart';
import 'gridwidget_view.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Navigation to Employee Screen
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EmployeeView(),
                    ),
                  );
                },
                child: const Text("Employee Screen"),
              ),
            ),

            const SizedBox(height: 20),

            // Navigation to Grid View Screen
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const GridWidgetView(),
                    ),
                  );
                },
                child: const Text("Grid View Screen"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}