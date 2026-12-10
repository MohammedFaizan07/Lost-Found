import 'package:material_ui/material_ui.dart';

import '../../core/widgets/category_dropdown.dart';
import '../../core/widgets/custom_text_field.dart';

enum ReportType { lost, found }

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key, required this.type});

  final ReportType type;

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  static const _ink = Color(0xFF172033);
  static const _surface = Color(0xFFF8F8F7);
  static const _yellow = Color(0xFFFFC229);
  bool get _isFound => widget.type == ReportType.found;
  String get _reportName => _isFound ? 'Found' : 'Lost';
  String get _reportNameLower => _isFound ? 'found' : 'lost';

  // Form key
  final _formKey = GlobalKey<FormState>();

  // Text controllers
  final _itemNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _dateController = TextEditingController();

  // Selected category
  String? selectedCategory;

  DateTime? selectedDate;

  // Available categories
  final List<String> categories = [
    'Electronics',
    'Documents',
    'Wallets and Purses',
    'Bags',
    'Keys',
    'Jewellery',
    'Clothing',
    'Books',
    'Accessories',
    'Other',
  ];

  // Open date picker
  Future<void> selectReportDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null && mounted) {
      setState(() {
        selectedDate = pickedDate;
        _dateController.text = formatDate(pickedDate);
      });
    }
  }

  // Format date
  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Submit form
  void submitReport() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$_reportName report submitted successfully!')),
      );

      if (_isFound) {
        debugPrint('Found Item: ${_itemNameController.text}');
        debugPrint('Category: $selectedCategory');
        debugPrint('Description: ${_descriptionController.text}');
        debugPrint('Found Location: ${_locationController.text}');
        debugPrint('Found Date: $selectedDate');
      } else {
        print('Item: ${_itemNameController.text}');
        print('Category: $selectedCategory');
        print('Description: ${_descriptionController.text}');
        print('Location: ${_locationController.text}');
        print('Lost Date: ${selectedDate.toString()}');
      }
    }
  }

  @override
  void dispose() {
    _itemNameController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _surface,
      appBar: AppBar(
        backgroundColor: _surface,
        surfaceTintColor: Colors.transparent,
        foregroundColor: _ink,
        centerTitle: true,
        title: Text(
          'Report $_reportName Item',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF3CE),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CircleAvatar(
                            radius: 22,
                            backgroundColor: _yellow,
                            child: Icon(Icons.search_rounded, color: _ink),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _isFound
                                ? 'You found something?'
                                : 'Tell us what you lost',
                            style: const TextStyle(
                              color: _ink,
                              fontSize: 23,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            _isFound
                                ? 'Provide details to help the owner recover their item.'
                                : 'Provide details to help others identify your item.',
                            style: const TextStyle(
                              color: Color(0xFF68645C),
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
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
                        children: [
                          const Text(
                            'Item details',
                            style: TextStyle(
                              color: _ink,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'The more details, the easier it is to identify.',
                            style: TextStyle(
                              color: Color(0xFF858994),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 18),
                          CustomTextField(
                            controller: _itemNameController,
                            label: 'Item Name',
                            hint: 'Example: Black Wallet',
                            icon: Icons.inventory_2_outlined,
                          ),
                          const SizedBox(height: 14),
                          CategoryDropdown(
                            categories: categories,
                            selectedCategory: selectedCategory,
                            onChanged: (value) {
                              setState(() {
                                selectedCategory = value;
                              });
                            },
                          ),
                          const SizedBox(height: 14),
                          CustomTextField(
                            controller: _descriptionController,
                            maxLines: 3,
                            maxLength: _isFound ? 200 : null,
                            label: 'Description',
                            hint: _isFound
                                ? 'Describe the item you found'
                                : 'Describe your lost item',
                            icon: Icons.notes_rounded,
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'When & where',
                            style: TextStyle(
                              color: _ink,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 14),
                          CustomTextField(
                            readOnly: true,
                            controller: _dateController,
                            label: '$_reportName Date',
                            hint: 'Select $_reportNameLower date',
                            icon: Icons.calendar_today_outlined,
                            onTap: selectReportDate,
                            validationMessage:
                                'Please select $_reportNameLower date',
                          ),
                          const SizedBox(height: 14),
                          CustomTextField(
                            controller: _locationController,
                            label: '$_reportName Location',
                            hint: _isFound
                                ? 'Example: Near College Campus'
                                : 'Example: College Campus',
                            icon: Icons.location_on_outlined,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: submitReport,
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          backgroundColor: _yellow,
                          foregroundColor: _ink,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          'Submit $_reportName Report',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
