import 'package:flutter/material.dart';

class ReturnsDetailScreen extends StatefulWidget {
  const ReturnsDetailScreen({super.key});

  @override
  State<ReturnsDetailScreen> createState() => _ReturnsDetailScreenState();
}

class _ReturnsDetailScreenState extends State<ReturnsDetailScreen> {
  String selectedMonth = 'March';
  String selectedYear = '2024';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFF9FAFC,
      ), // Crisp canvas off-white background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0F172A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
          physics: const BouncingScrollPhysics(),
          children: [
            //---------------------------------------------------
            // Top Client Header Card Widget
            //---------------------------------------------------
            const _TopClientCard(clientName: 'RAM', gstin: '27ABCDE1234F1Z5'),
            const SizedBox(height: 18),

            //---------------------------------------------------
            // Filter & Returns Summary Card Section
            //---------------------------------------------------
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFE2E8F0).withOpacity(0.6),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Returns / GSTR-1 / IFF',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Filter section (Month / Quarter / Year)',
                    style: TextStyle(fontSize: 14, color: Color(0xFF64748B)),
                  ),
                  const SizedBox(height: 18),

                  // Twin Dropdown Row
                  Row(
                    children: [
                      Expanded(
                        child: _CustomDropdown(
                          value: selectedMonth,
                          items: const [
                            'January',
                            'February',
                            'March',
                            'April',
                            'May',
                          ],
                          onChanged: (val) =>
                              setState(() => selectedMonth = val!),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _CustomDropdown(
                          value: selectedYear,
                          items: const ['2023', '2024', '2025', '2026'],
                          onChanged: (val) =>
                              setState(() => selectedYear = val!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Apply Filter Flat Button
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.filter_alt_outlined,
                      size: 18,
                      color: Colors.white,
                    ),
                    label: const Text(
                      'Apply Filter',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB), // Primary Blue
                      minimumSize: const Size(double.infinity, 48),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // List Item Status Details
                  const Text(
                    'Summary',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const _StatusRowItem(
                    icon: Icons.hourglass_top_rounded,
                    iconColor: Color(0xFFD97706), // Warm Amber
                    title: 'Pending',
                    value: '1',
                  ),
                  const _StatusRowItem(
                    icon: Icons.error_outline_outlined,
                    iconColor: Color(0xFFEF4444), // Crimson Red
                    title: 'Overdue',
                    value: '2',
                  ),
                  const _StatusRowItem(
                    icon: Icons.check_circle_outline_rounded,
                    iconColor: Color(0xFF10B981), // Vibrant Mint
                    title: 'Filed',
                    value: '0',
                    isLast: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            //---------------------------------------------------
            // Lower Segmented GSTR-3B Summary Bar
            //---------------------------------------------------
            const _Gstr3bSummaryCard(
              period: 'Mar 2024',
              filedCount: '0',
              pendingCount: '5',
              overdueCount: '9',
            ),
          ],
        ),
      ),
    );
  }
}

//---------------------------------------------------
// 1. Top Client Header Component
//---------------------------------------------------
class _TopClientCard extends StatelessWidget {
  final String clientName;
  final String gstin;

  const _TopClientCard({required this.clientName, required this.gstin});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0).withOpacity(0.6)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.business_outlined,
              color: Color(0xFF2563EB),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                clientName,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                gstin,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF94A3B8),
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//---------------------------------------------------
// 2. Beautiful Form Fields Dropdown Wrapper
//---------------------------------------------------
class _CustomDropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _CustomDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF64748B),
          ),
          style: const TextStyle(
            fontSize: 15,
            color: Color(0xFF0F172A),
            fontWeight: FontWeight.w500,
          ),
          items: items.map((String item) {
            return DropdownMenuItem<String>(value: item, child: Text(item));
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

//---------------------------------------------------
// 3. Document Item State Row Element
//---------------------------------------------------
class _StatusRowItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String value;
  final bool isLast;

  const _StatusRowItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets
          .zero, // Clear layout constraints vertical spacing matches image
    );
  }
}

//---------------------------------------------------
// 4. Lower Horizontally Segmented Info Card
//---------------------------------------------------
class _Gstr3bSummaryCard extends StatelessWidget {
  final String period;
  final String filedCount;
  final String pendingCount;
  final String overdueCount;

  const _Gstr3bSummaryCard({
    required this.period,
    required this.filedCount,
    required this.pendingCount,
    required this.overdueCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFFEBF2FA), // Elegant faint soft blue card surface
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'GSTR-3B Summary ($period)',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildMetricItem('Filed', filedCount),
              _buildDivider(),
              _buildMetricItem('Pending', pendingCount),
              _buildDivider(),
              _buildMetricItem('Overdue', overdueCount),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricItem(String label, String count) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            count,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(width: 1, height: 32, color: const Color(0xFFCBD5E1));
  }
}
