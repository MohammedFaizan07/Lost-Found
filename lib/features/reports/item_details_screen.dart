import 'package:material_ui/material_ui.dart';

import '../../shared/models/item_report.dart';

class ItemDetailsScreen extends StatelessWidget {
  final ItemReport item;

  const ItemDetailsScreen({super.key, required this.item});

  static const _ink = Color(0xFF172033);
  static const _surface = Color(0xFFF8F8F7);
  static const _yellow = Color(0xFFFFC229);

  bool get _isFound => item.reportType.toLowerCase() == 'found';

  IconData get _categoryIcon => switch (item.category) {
    'Electronics' => Icons.headphones_outlined,
    'Documents' => Icons.description_outlined,
    'Wallets and Purses' => Icons.account_balance_wallet_outlined,
    'Bags' => Icons.backpack_outlined,
    'Keys' => Icons.key_outlined,
    'Jewellery' => Icons.diamond_outlined,
    'Clothing' => Icons.checkroom_outlined,
    'Books' => Icons.menu_book_outlined,
    'Accessories' => Icons.watch_outlined,
    _ => Icons.inventory_2_outlined,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _surface,
      appBar: AppBar(
        backgroundColor: _surface,
        surfaceTintColor: Colors.transparent,
        foregroundColor: _ink,
        centerTitle: true,
        title: const Text(
          'Item Details',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 20),
                  _buildCard(
                    children: [
                      _InfoTile(
                        icon: Icons.category_outlined,
                        label: 'Category',
                        value: item.category,
                      ),
                      _InfoTile(
                        icon: Icons.location_on_outlined,
                        label: _isFound ? 'Found at' : 'Lost at',
                        value: item.location,
                      ),
                      _InfoTile(
                        icon: Icons.calendar_today_outlined,
                        label: _isFound ? 'Found on' : 'Lost on',
                        value: item.date,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildCard(
                    children: [
                      const Text(
                        'Description',
                        style: TextStyle(
                          color: _ink,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item.description,
                        style: const TextStyle(
                          color: Color(0xFF555555),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3CE),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: const BoxDecoration(
              color: _yellow,
              shape: BoxShape.circle,
            ),
            child: Icon(_categoryIcon, size: 46, color: _ink),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: _ink,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _isFound ? 'FOUND' : 'LOST',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            item.itemName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _ink,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A172033),
            blurRadius: 18,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3CE),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: 22, color: ItemDetailsScreen._ink),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF858994),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: ItemDetailsScreen._ink,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
