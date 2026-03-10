import 'package:flutter/material.dart';
import '../widgets/dark_button.dart';
import '../widgets/summary_card.dart';
import '../mock/mock_attendant.dart';
import 'success_screen.dart';

class ConfirmScreen extends StatelessWidget {
  final double fuelAmount;

  const ConfirmScreen({
    super.key,
    required this.fuelAmount,
  });

  @override
  Widget build(BuildContext context) {
    final attendant = MockData.mockAttendant;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Transaction'),
        backgroundColor: const Color(0xFF141414),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SummaryCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pump Name',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      attendant.pumpName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Fuel Amount',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '₹ ${fuelAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1DB954),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              DarkButton(
                label: 'Confirm',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SuccessScreen(),
                    ),
                  );
                },
                isPrimary: true,
              ),
              const SizedBox(height: 16),
              DarkButton(
                label: 'Cancel',
                onPressed: () {
                  Navigator.pop(context);
                },
                isPrimary: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
