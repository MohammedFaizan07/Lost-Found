import 'package:material_ui/material_ui.dart';

class MyReportsScreen extends StatefulWidget {
  const MyReportsScreen({super.key});

  @override
  State<MyReportsScreen> createState() => _MyReportsScreenState();
}

class _MyReportsScreenState extends State<MyReportsScreen> {
  static const _ink = Color(0xFF172033);
  static const _surface = Color(0xFFF8F8F7);
  static const _yellow = Color(0xFFFFC229);

  String selectedFilter = 'All';

  final List<Map<String, String>> reports = [
    {
      'name': 'Black Wallet',
      'location': 'Near College Library',
      'type': 'Lost',
      'status': 'Pending',
    },
    {
      'name': 'Boat Headphones',
      'location': 'College Canteen',
      'type': 'Found',
      'status': 'Recovered',
    },
    {
      'name': 'College ID Card',
      'location': 'Classroom',
      'type': 'Lost',
      'status': 'Pending',
    },
  ];

  int _count(String type) => reports.where((r) => r['type'] == type).length;

  @override
  Widget build(BuildContext context) {
    final filteredReports = selectedFilter == 'All'
        ? reports
        : reports.where((report) => report['type'] == selectedFilter).toList();

    return Scaffold(
      backgroundColor: _surface,
      appBar: AppBar(
        backgroundColor: _surface,
        surfaceTintColor: Colors.transparent,
        foregroundColor: _ink,
        centerTitle: true,
        title: const Text(
          'Explorer',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: [
                _buildSummary(),
                const SizedBox(height: 18),
                _buildFilters(),
                const SizedBox(height: 18),
                if (filteredReports.isEmpty)
                  _buildEmptyState()
                else
                  for (final report in filteredReports) _ReportCard(report),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3CE),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundColor: _yellow,
            child: Icon(Icons.assignment_outlined, color: _ink),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your activity',
                  style: TextStyle(
                    color: _ink,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Track everything you reported',
                  style: TextStyle(color: Color(0xFF68645C), fontSize: 13),
                ),
              ],
            ),
          ),
          _SummaryStat(value: _count('Lost'), label: 'Lost'),
          const SizedBox(width: 10),
          _SummaryStat(value: _count('Found'), label: 'Found'),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A172033),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          for (final filter in ['All', 'Lost', 'Found'])
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => selectedFilter = filter),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: selectedFilter == filter
                        ? _yellow
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    filter,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: selectedFilter == filter
                          ? _ink
                          : const Color(0xFF858994),
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: Color(0xFFFFF3CE),
            child: Icon(Icons.search_off_rounded, size: 34, color: _ink),
          ),
          SizedBox(height: 16),
          Text(
            'No reports found',
            style: TextStyle(
              color: _ink,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Reports you submit will show up here.',
            style: TextStyle(color: Color(0xFF858994), fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            '$value',
            style: const TextStyle(
              color: _MyReportsScreenState._ink,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Color(0xFF858994), fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard(this.report);

  final Map<String, String> report;

  @override
  Widget build(BuildContext context) {
    final isFound = report['type'] == 'Found';
    final recovered = report['status'] == 'Recovered';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A172033),
            blurRadius: 16,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isFound
                  ? const Color(0xFFE4F5EA)
                  : const Color(0xFFFFF3CE),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              isFound
                  ? Icons.volunteer_activism_outlined
                  : Icons.search_rounded,
              color: _MyReportsScreenState._ink,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  report['name']!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _MyReportsScreenState._ink,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 15,
                      color: Color(0xFF858994),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        report['location']!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF555555),
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _Badge(
                      label: report['type']!.toUpperCase(),
                      background: _MyReportsScreenState._ink,
                      foreground: Colors.white,
                    ),
                    const SizedBox(width: 8),
                    _Badge(
                      label: report['status']!,
                      background: recovered
                          ? const Color(0xFFE4F5EA)
                          : const Color(0xFFFFF3CE),
                      foreground: recovered
                          ? const Color(0xFF1F7A3E)
                          : const Color(0xFF8A6100),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFFAEB1BA)),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
