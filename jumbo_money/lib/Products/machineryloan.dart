import 'package:flutter/material.dart';

void main() {
  runApp(const MachineryLoan());
}

class MachineryLoan extends StatelessWidget {
  const MachineryLoan({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MachineryLoanScreen());
  }
}

class MachineryLoanScreen extends StatelessWidget {
  const MachineryLoanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFF18233C),
        title: const Text(
          'Machinery Loans',
          style: TextStyle(color: Colors.white, fontFamily: 'Helvetica Neue'),
        ),
        leading: IconButton(
          icon: Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF6664F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Row(
              children: const [
                Icon(Icons.location_city),
                SizedBox(width: 8),
                Text(
                  'Enter PIN Code to check offers',
                  style: TextStyle(fontFamily: 'Helvetica Neue'),
                ),
                Spacer(),
                Text(
                  'Check',
                  style: TextStyle(
                    color: Colors.blue,
                    fontFamily: 'Helvetica Neue',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),
            const Divider(height: 32, thickness: 1, color: Colors.grey),

            const Text(
              '1 Offer Available',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                fontFamily: 'Helvetica Neue',
              ),
            ),

            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Colors.cyanAccent,
                    Color.fromARGB(255, 225, 225, 225),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Text(
                        'Machinery Loans',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          fontFamily: 'Helvetica Neue',
                        ),
                      ),
                      Spacer(),
                      Text(
                        'JUMBO',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 21,
                          color: Colors.purple,
                          fontFamily: 'Helvetica Neue',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  const Text(
                    '🏦 Loan amount: Up to ₹5 crores',
                    style: TextStyle(
                      fontSize: 15,
                      fontFamily: 'Helvetica Neue',
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '📈 Interest rate: Starting from 8.3% p.a',
                    style: TextStyle(
                      fontSize: 15,
                      fontFamily: 'Helvetica Neue',
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'View all Details and Benefits >',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                      fontFamily: 'Helvetica Neue',
                    ),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Payout\nUpto 0.25%',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          fontFamily: 'Helvetica Neue',
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        width: 130,
                        decoration: BoxDecoration(
                          color: const Color(0xFF6664F6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'Sell Now',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Helvetica Neue',
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
