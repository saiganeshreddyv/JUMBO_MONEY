import 'package:flutter/material.dart';

class LeadsScreen extends StatelessWidget {
  const LeadsScreen({super.key});

  void _openApplicationStatusSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        final List<String> applicationStatuses = [
          "Application Not Started",
          "Application Incomplete",
          "Documentation Pending",
          "Video KYC Pending",
          "FD Payment Pending",
          "Approval Pending from Brand",
          "Sign/emendate agreement pending",
          "Activation Pending",
        ];

        return SizedBox(
          height: 620,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Filter by Application Status",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Helvetica Neue',
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Column(
                  children:
                      applicationStatuses
                          .map(
                            (status) => ListTile(
                              leading: const Icon(
                                Icons.check_box_outline_blank,
                              ),
                              title: Text(
                                status,
                                style: const TextStyle(
                                  fontFamily: 'Helvetica Neue',
                                ),
                              ),
                              onTap: () {
                                Navigator.pop(context);
                              },
                            ),
                          )
                          .toList(),
                ),

                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Clear Filter",
                          style: TextStyle(fontFamily: 'Helvetica Neue'),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF6664F6),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text(
                          "Apply",
                          style: TextStyle(fontFamily: 'Helvetica Neue'),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openLeadStatusSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        final List<String> leadStatuses = [
          "Link Shared",
          "Application In - Progress",
          "Sale Partly Completed",
          "Sale Completed",
          "Application Rejected",
          "Lead Expired",
        ];

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Filter by Lead Status",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Helvetica Neue',
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ...leadStatuses.map(
                (status) => ListTile(
                  leading: const Icon(Icons.check_box_outline_blank),
                  title: Text(status),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Clear Filter"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF6664F6),
                        foregroundColor: Colors.white,
                      ),
                      child: const Text(
                        "Apply",
                        style: TextStyle(fontFamily: 'Helvetica Neue'),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 270,
                padding: const EdgeInsets.all(16),
                color: const Color(0xFF18233C),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "My Leads",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Helvetica Neue',
                          ),
                        ),
                        Row(
                          children: [
                            Icon(Icons.download, color: Colors.white, size: 20),
                            SizedBox(width: 6),
                            Text(
                              "Download Report",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontFamily: 'Helvetica Neue',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white24, width: 2),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _statusItem(
                            Icons.check_circle,
                            "0",
                            "Fulfilled",
                            Colors.green,
                          ),
                          _statusItem(
                            Icons.access_time,
                            "0",
                            "Pending",
                            Colors.orange,
                          ),
                          _statusItem(
                            Icons.cancel,
                            "0",
                            "Rejected",
                            Colors.red,
                          ),
                          _statusItem(
                            Icons.event_busy,
                            "0",
                            "Expired",
                            Colors.redAccent,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 154, 154, 154),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Search by Name or Number",
                          border: InputBorder.none,
                          icon: Icon(Icons.search),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => _openLeadStatusSheet(context),
                      child: _dropdownButton("Lead Status"),
                    ),
                    GestureDetector(
                      onTap: () => _openApplicationStatusSheet(context),
                      child: _dropdownButton("Application Status"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
              Column(
                children: [
                  Image.asset("assets/leadsfile.png", height: 120),
                  const SizedBox(height: 16),
                  const Text(
                    "No Leads Added yet",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[50],
                      foregroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: const Icon(Icons.currency_rupee, size: 18),
                    label: const Text("Start Selling"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _statusItem(
    IconData icon,
    String count,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 29),
            const SizedBox(width: 10),
            Text(
              count,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 18),
        ),
      ],
    );
  }

  static Widget _dropdownButton(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    );
  }
}
