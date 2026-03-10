class Attendant {
  final String name;
  final String mobile;
  final String pumpName;

  Attendant({
    required this.name,
    required this.mobile,
    required this.pumpName,
  });
}

class Transaction {
  final String id;
  final double amount;
  final DateTime date;
  final String status;

  Transaction({
    required this.id,
    required this.amount,
    required this.date,
    required this.status,
  });
}

class Driver {
  final String name;
  final String vehicleNumber;
  final String transporterName;

  Driver({
    required this.name,
    required this.vehicleNumber,
    required this.transporterName,
  });
}

// Mock data instances
class MockData {
  static final Attendant mockAttendant = Attendant(
    name: 'Rajesh Kumar',
    mobile: '+91 9876543210',
    pumpName: 'Porttivo Fuel Station - Mumbai',
  );

  static final List<Transaction> mockTransactions = [
    Transaction(
      id: 'TXN001',
      amount: 2500.00,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      status: 'Completed',
    ),
    Transaction(
      id: 'TXN002',
      amount: 1800.00,
      date: DateTime.now().subtract(const Duration(hours: 5)),
      status: 'Completed',
    ),
    Transaction(
      id: 'TXN003',
      amount: 3200.00,
      date: DateTime.now().subtract(const Duration(hours: 8)),
      status: 'Completed',
    ),
  ];

  static final Driver mockDriver = Driver(
    name: 'Amit Sharma',
    vehicleNumber: 'MH-12-AB-1234',
    transporterName: 'Sharma Transport Services',
  );

  static int getTodayTransactionCount() {
    final today = DateTime.now();
    return mockTransactions.where((txn) {
      return txn.date.year == today.year &&
          txn.date.month == today.month &&
          txn.date.day == today.day;
    }).length;
  }

  static List<Transaction> getTodayTransactions() {
    final today = DateTime.now();
    return mockTransactions.where((txn) {
      return txn.date.year == today.year &&
          txn.date.month == today.month &&
          txn.date.day == today.day;
    }).toList();
  }

  static double getTodayTotalAmount() {
    return getTodayTransactions()
        .fold(0.0, (sum, txn) => sum + txn.amount);
  }
}
