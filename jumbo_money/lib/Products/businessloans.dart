import 'package:flutter/material.dart';

class BusinessLoansScreen extends StatelessWidget {
  const BusinessLoansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF18233C),
        title: const Text(
          'Business Loans',
          style: TextStyle(color: Colors.white, fontFamily: 'Helvetica Neue'),
        ),
        leading: IconButton(
          icon: Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: Color(0xFF6664F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
              const Divider(height: 32, thickness: 1, color: Colors.grey),
              const Text(
                'Total 2 Offers Available',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Helvetica Neue',
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Earn 200 Coins on every sale',
                style: TextStyle(fontFamily: 'Helvetica Neue'),
              ),
              Divider(height: 15, thickness: 1, color: Colors.grey),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: [
                    _buildLoanCard(
                      Colors.orange,
                      'FlexiLoans',
                      'Loan amount: Up to ₹20 lakhs\nInterest Rate: Starting from 12% p.a',
                      'Upto 0.25%',
                    ),
                    const SizedBox(height: 16),
                    _buildLoanCard(
                      Colors.blue,
                      'Lendingkart Business Loans',
                      'Loan amount: ₹1 Lakhs to ₹35 Lakhs\nInterest rate: 18% - 26.4% p.a',
                      'Upto 1.75%',
                    ),
                    const SizedBox(height: 16),
                    _buildLoanCard(
                      Colors.green,
                      'Home Loans',
                      'Loan amount: Up to ₹30 Lakhs\nInterest rate: 12.75% p.a onwards',
                      '',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoanCard(
    Color bgColor,
    String title,
    String details,
    String payout,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [bgColor.withOpacity(0.8), Colors.white],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: bgColor, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(details),
              const Spacer(),
              Text(
                'JUMBO',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.purpleAccent,
                  fontSize: 22,
                  fontFamily: 'Helvetica Neue',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'View all Details and Benefits >',
            style: TextStyle(
              fontSize: 14,
              color: Colors.blue,
              fontFamily: 'Helvetica Neue',
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Payout: $payout',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Helvetica Neue',
            ),
          ),
          const SizedBox(height: 12),
          Container(
            alignment: Alignment.center,
            width: 500,
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xFF6664F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextButton(
              onPressed: () {},
              child: const Text(
                'Sell Now',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: 'Helvetica Neue',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
