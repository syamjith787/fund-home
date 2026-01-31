import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double totalAmount = 0.0;
  final TextEditingController amountController = TextEditingController();
  List<String> transactions = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // Load saved total amount and transactions
  Future<void> loadData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      totalAmount = prefs.getDouble('totalAmount') ?? 0.0;
      transactions = prefs.getStringList('transactions') ?? [];
    });
  }

  // Save total amount and transactions
  Future<void> saveData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('totalAmount', totalAmount);
    await prefs.setStringList('transactions', transactions);
  }

  void addAmount() {
    double addedAmount = double.tryParse(amountController.text) ?? 0;
    if (addedAmount <= 0) return;

    setState(() {
      totalAmount += addedAmount;
      transactions.insert(0, "+\$${addedAmount.toStringAsFixed(2)}");
      amountController.clear();
    });

    saveData();
  }

  void resetAll() {
    setState(() {
      totalAmount = 0.0;
      transactions.clear();
    });
    saveData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Fund Home'),
        actions: [
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: resetAll,
            tooltip: 'Reset All',
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Amount',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '\$${totalAmount.toStringAsFixed(2)}',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Enter Amount',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.attach_money),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: addAmount,
              icon: Icon(Icons.add),
              label: Text('Add Amount'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: transactions.isEmpty
                  ? Center(
                      child: Text(
                        'No transactions yet',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: transactions.length,
                      itemBuilder: (context, index) {
                        return Card(
                          elevation: 2,
                          margin: EdgeInsets.symmetric(vertical: 5),
                          child: ListTile(
                            leading: Icon(Icons.monetization_on),
                            title: Text(transactions[index]),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
