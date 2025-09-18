import 'package:flutter/material.dart';

import 'dart:async';

import 'package:jumbo_money/Profile/profile.dart';

void main() {
  runApp(const HomePageApp());
}

class HomePageApp extends StatelessWidget {
  const HomePageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomePageScreen());
  }
}

class AllOptionsBottomSheet extends StatelessWidget {
  const AllOptionsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> options = [
      {'icon': Icons.credit_card, 'label': 'ID Card'},
      {'icon': Icons.business, 'label': 'Business Card'},
      {'icon': Icons.school, 'label': 'Training'},
      {'icon': Icons.score, 'label': 'Credit Score Check'},
      {'icon': Icons.local_offer, 'label': 'Best Offers'},
      {'icon': Icons.people, 'label': 'Customers'},
      {'icon': Icons.person, 'label': 'Leads'},
      {'icon': Icons.description, 'label': 'Offer Letter'},
      {'icon': Icons.group, 'label': 'My Teams'},
      {'icon': Icons.card_giftcard, 'label': 'Refer & Earn'},
    ];

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      minChildSize: 0.4,
      builder: (context, scrollController) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            controller: scrollController,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.9,
            ),
            itemCount: options.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${options[index]['label']} clicked"),
                    ),
                  );
                },
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white,
                      child: Icon(
                        options[index]['icon'],
                        size: 30,
                        color: Color(0xFF6664F6),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      options[index]['label'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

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

class HomePageScreen extends StatelessWidget {
  const HomePageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image.asset(
                  'assets/homebackground.png',
                  width: double.infinity,
                  height: 420,
                  fit: BoxFit.cover,
                ),
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProfileScreen(),
                                  ),
                                );
                              },
                              child: CircleAvatar(
                                radius: 22,
                                backgroundColor: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Hello',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontFamily: 'Helvetica Neue',
                                  ),
                                ),
                                Text(
                                  'Vanipenta Sai',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.white,
                                    fontFamily: 'Helvetica Neue',
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            IconButton(
                              icon: const Icon(
                                Icons.help_outline,
                                color: Colors.white,
                              ),
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.notifications_none,
                                color: Colors.white,
                              ),
                              onPressed: () {},
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),

                        const Center(
                          child: Text(
                            'EARN IN EASY 3 STEPS',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.white,
                              fontFamily: 'Helvetica Neue',
                            ),
                          ),
                        ),

                        const SizedBox(height: 35),

                        SizedBox(
                          height: 230,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              _buildStepCard(
                                'STEP 1',
                                'Add a customer to check credit card and loan offer',
                                'Add your first customer',
                                'How to Add Customer?',
                              ),
                              const SizedBox(width: 12),
                              _buildStepCard(
                                'STEP 2',
                                'Share link with customer and help them get started',
                                'Task Locked',
                                'How to Share Card Link?',
                              ),
                              const SizedBox(width: 12),
                              _buildStepCard(
                                'STEP 3',
                                'Help the customer complete their application and earn upto ₹3500',
                                'Task Locked',
                                'How to Track Application?',
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 55),

                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey, width: 3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            tileColor: Colors.white.withOpacity(0.8),
                            leading: const Icon(Icons.sell),
                            title: const Text(
                              'Sell Loans',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Helvetica Neue',
                              ),
                            ),
                            subtitle: const Text(
                              'Check eligibility of your customer',
                              style: TextStyle(fontFamily: 'Helvetica Neue'),
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios),
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(height: 24),
                        const AutoImageSlider(),
                        const SizedBox(height: 24),

                        const SizedBox(height: 16),

                        Container(
                          height: 180,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey, width: 3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.only(top: 15),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  _buildIconItem(Icons.credit_card, 'ID Card'),
                                  _buildIconItem(
                                    Icons.business,
                                    'Business Card',
                                  ),
                                  _buildIconItem(Icons.school, 'Training'),
                                  _buildIconItem(
                                    Icons.score,
                                    'Credit Score Check',
                                  ),
                                ],
                              ),
                              const SizedBox(height: 21),
                              Container(
                                height: 53,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: TextButton(
                                    onPressed: () {
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        backgroundColor: Colors.white,
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.vertical(
                                            top: Radius.circular(20),
                                          ),
                                        ),
                                        builder: (context) {
                                          return const AllOptionsBottomSheet();
                                        },
                                      );
                                    },
                                    child: const Text(
                                      'View all',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Helvetica Neue',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'Higher Earnings on Credit Cards',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            fontFamily: 'Helvetica Neue',
                          ),
                        ),
                        const SizedBox(height: 16),

                        SizedBox(
                          height: 140,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              _buildCreditCard(
                                'Earn Upto ₹3600',
                                'HSBC',
                                Colors.grey,
                              ),
                              const SizedBox(width: 12),
                              _buildCreditCard(
                                'Earn Upto ₹1500',
                                'YES BANK',
                                Colors.blue,
                              ),
                              const SizedBox(width: 12),
                              _buildCreditCard(
                                'Earn Upto ₹2100',
                                'AXIS BANK',
                                Colors.brown,
                              ),
                              const SizedBox(width: 12),
                              _buildCreditCard(
                                'Earn Upto ₹1600',
                                'IndusInd Bank',
                                Colors.grey,
                              ),
                              const SizedBox(width: 12),
                              _buildCreditCard(
                                'Earn Upto ₹2000',
                                'HDFC BANK',
                                Colors.grey,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'Popular Products on Jumbo Partner',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            fontFamily: 'Helvetica Neue',
                          ),
                        ),
                        const SizedBox(height: 16),

                        SizedBox(
                          height: 400,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              Column(
                                children: [
                                  _buildProductCard(
                                    'Guaranteed\nIncome',
                                    'assets/GuaranteedIncome.jpg',
                                  ),
                                  const SizedBox(height: 12),
                                  _buildProductCard(
                                    'Instant Disbursal\nLoans',
                                    'assets/Instantdisburalloans.jpg',
                                  ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              Column(
                                children: [
                                  _buildProductCard(
                                    'Lifetime Free\nCredit Cards',
                                    'assets/lifetimefreecreditcards.jpg',
                                  ),
                                  const SizedBox(height: 12),
                                  _buildProductCard(
                                    'Instant Bank\nAccounts',
                                    'assets/instantBankAccounts.jpg',
                                  ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              Column(
                                children: [
                                  _buildProductCard(
                                    'Best Cards for\nFuel Savings',
                                    'assets/BestCardsforTravelbenifits.png',
                                  ),
                                  const SizedBox(height: 12),
                                  _buildProductCard(
                                    'Loans with Zero\nDocumentation',
                                    'assets/LowInterestratepersonalloans.jpg',
                                  ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              Column(
                                children: [
                                  _buildProductCard(
                                    'Best Cards for\nTravel Benefits',
                                    'assets/BestCardsforTravelbenifits.png',
                                  ),
                                  const SizedBox(height: 12),
                                  _buildProductCard(
                                    'Best Demat\nAccounts',
                                    'assets/BestDematAccounts.jpg',
                                  ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              Column(
                                children: [
                                  _buildProductCard(
                                    'RuPay UPI\nCredit Cards',
                                    'assets/Rupayupicreditcard.png',
                                  ),
                                  const SizedBox(height: 12),
                                  _buildProductCard(
                                    'Low Interest Rate\nPersonal Account',
                                    'assets/LowInterestratepersonalloans.jpg',
                                  ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              Column(
                                children: [
                                  _buildProductCard(
                                    'Top Cards for\nMovies & Dining',
                                    'assets/Topcardsformoviesanddining.png',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Divider(color: Colors.grey, thickness: 2),
                        const SizedBox(height: 16),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Find New Customers',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.black,
                                fontFamily: 'Helvetica Neue',
                              ),
                            ),
                            Text(
                              'View All',
                              style: TextStyle(
                                color: Colors.blue,
                                fontFamily: 'Helvetica Neue',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        SizedBox(
                          height: 140,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              _buildInfoCard(
                                'Check Credit Score',
                                'Share free credit score link in network',
                              ),
                              const SizedBox(width: 12),
                              _buildInfoCard(
                                'Share Your Website',
                                'Share with network to get customers',
                              ),
                              const SizedBox(width: 12),
                              _buildInfoCard(
                                'Sales Toolkit',
                                'Share with network to get customers',
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),
                        const Divider(color: Colors.grey, thickness: 2),
                        const SizedBox(height: 16),

                        const Text(
                          'Learn how to sell & earn',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            fontFamily: 'Helvetica Neue',
                          ),
                        ),
                        const SizedBox(height: 16),

                        SizedBox(
                          height: 180,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              _buildInfoCards(
                                'How to Start earning on Jumbo Partner?',
                                '',
                              ),
                              const SizedBox(width: 12),
                              _buildInfoCards(
                                'How to sell Credit Cards & Loans?',
                                '',
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.grey[400],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Grow your Business\nCreate your personal website & grow your business\nStart Now >>',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildSocialIcon(Icons.chat, Colors.green),
                              _buildSocialIcon(Icons.telegram, Colors.blue),
                              _buildSocialIcon(
                                Icons.youtube_searched_for,
                                Colors.red,
                              ),
                              _buildSocialIcon(Icons.link, Colors.blueAccent),
                              _buildSocialIcon(Icons.camera_alt, Colors.purple),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepCard(
    String step,
    String description,
    String buttonText,
    String infoText,
  ) {
    return Column(
      children: [
        Container(
          width: 350,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                step,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 40, 158, 44),
                  fontFamily: 'Helvetica Neue',
                ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily: 'Helvetica Neue',
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                color: Color(0xFF6664F6),
                child: Text(
                  buttonText,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: TextButton(
            onPressed: () {},
            style: ButtonStyle(
              padding: WidgetStateProperty.all(
                const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              ),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              backgroundColor: WidgetStateProperty.all(Colors.grey[200]!),
              foregroundColor: WidgetStateProperty.all(Colors.black),
            ),
            child: Text(
              infoText,
              style: TextStyle(fontFamily: 'Helvetica Neue'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIconItem(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          // ignore: deprecated_member_use
          backgroundColor: Colors.white.withOpacity(0.8),
          child: Icon(icon, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontFamily: 'Helvetica Neue',
          ),
        ),
      ],
    );
  }

  Widget _buildCreditCard(String earnText, String bankName, Color co) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: co,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            color: Colors.amber,
            child: Text(
              earnText,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'Helvetica Neue',
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'CREDIT CARDS',
            style: TextStyle(
              color: Color.fromARGB(255, 237, 237, 237),
              fontFamily: 'Helvetica Neue',
            ),
          ),
          const SizedBox(height: 8),
          Text(
            bankName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              fontFamily: 'Helvetica Neue',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(String title, String imagePath) {
    return Container(
      width: 150,
      height: 170,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[300],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              width: 150,
              height: 170,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Helvetica Neue',
                ),
                textAlign: TextAlign.left,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String subtitle) {
    return Container(
      width: 200,
      padding: const EdgeInsets.only(top: 35, bottom: 16, left: 16, right: 16),
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'Helvetica Neue',
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey[700],
              fontFamily: 'Helvetica Neue',
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCards(String title, String subtitle) {
    return Column(
      children: [
        Container(
          width: 300,
          height: 120,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        SizedBox(height: 8),
        SizedBox(
          height: 40,
          width: 300,
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Helvetica Neue',
            ),
            textAlign: TextAlign.left,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon, Color color) {
    return CircleAvatar(
      backgroundColor: color,
      radius: 24,
      child: Icon(icon, color: Colors.white, size: 28),
    );
  }
}
