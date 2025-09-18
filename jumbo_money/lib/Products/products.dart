import 'package:flutter/material.dart';
import 'package:jumbo_money/Products/businessloans.dart';
import 'package:jumbo_money/Products/insurance.dart';
import 'package:jumbo_money/Products/machineryloan.dart';
import 'homeloan.dart';
import 'dart:async';

class AutoImageSlider extends StatefulWidget {
  const AutoImageSlider({super.key});

  @override
  State<AutoImageSlider> createState() => _AutoImageSliderState();
}

class _AutoImageSliderState extends State<AutoImageSlider> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<String> imageList = [
    'assets/a1.jpg',
    'assets/a2.jpg',
    'assets/a3.jpg',
  ];

  @override
  void initState() {
    super.initState();
    Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentPage < imageList.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      _controller.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: PageView.builder(
        controller: _controller,
        itemCount: imageList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imageList[index],
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          );
        },
      ),
    );
  }
}

class ProductsSection extends StatelessWidget {
  const ProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Best Selling Products on JUMBO",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Helvetica Neue',
                ),
              ),
              const SizedBox(height: 12),
              Divider(height: 4, color: Colors.grey[400], thickness: 3),
              SizedBox(height: 24),
              const AutoImageSlider(),
              const SizedBox(height: 24),
              Divider(height: 4, color: Colors.grey[400], thickness: 3),
              const SizedBox(height: 24),
              const Text(
                "Select from categories to sell",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Helvetica Neue',
                ),
              ),
              const SizedBox(height: 12),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 18,
                mainAxisSpacing: 20,
                childAspectRatio: 0.9,
                children: [
                  ProductCard(
                    title: "Credit Cards",
                    subtitle: "Earn Upto ₹4000",
                  ),
                  ProductCard(
                    title: "SBM JUMBO Credit Card",
                    subtitle: "Earn Upto ₹1000",
                  ),
                  ProductCard(
                    title: "Personal Loans",
                    subtitle: "Earn Upto ₹1400",
                  ),
                  ProductCard(
                    title: "Bank Accounts",
                    subtitle: "Earn Upto ₹800",
                  ),
                  ProductCard(
                    title: "Home Loans",
                    subtitle: "Earn Upto 0.25%",
                    onTap: (context) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeLoanScreen(),
                        ),
                      );
                    },
                  ),
                  ProductCard(
                    title: "Credit Builder Membership",
                    subtitle: "Earn Upto ₹300",
                  ),
                  ProductCard(
                    title: "Business Loans",
                    subtitle: "Earn Upto 2.3%",
                    onTap: (context) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BusinessLoansScreen(),
                        ),
                      );
                    },
                  ),
                  ProductCard(
                    title: "Insurance",
                    subtitle: "Earn Upto 30.0%",
                    onTap: (context) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const InsuranceScreen(),
                        ),
                      );
                    },
                  ),
                  ProductCard(
                    title: "Demat Account",
                    subtitle: "Earn Upto ₹350",
                  ),
                  ProductCard(title: "Investments", subtitle: "Earn Upto ₹200"),
                  ProductCard(title: "Other Loans", subtitle: "Earn Upto 1.0%"),
                  ProductCard(
                    title: "Machinery Loans",
                    subtitle: "Earn Upto 2.4%",
                    onTap: (context) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MachineryLoanScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final void Function(BuildContext context)? onTap;

  const ProductCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap != null ? () => onTap!(context) : null,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 3),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
                fontFamily: 'Helvetica Neue',
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Color.fromARGB(137, 0, 0, 0),
                fontFamily: 'Helvetica Neue',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
