class WalletModel {
  static int balance = 500000; // saldo dummy Rp 500.000

  static List<Map<String, dynamic>> history = [];

  static bool pay(int amount) {
    if (balance < amount) return false;

    balance -= amount;
    history.add({
      "date": DateTime.now(),
      "amount": amount,
      "type": "Payment",
      "status": "Success",
    });
    return true;
  }
}
