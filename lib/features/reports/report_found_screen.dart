import 'package:material_ui/material_ui.dart';

import 'report_screen.dart';

class ReportFoundScreen extends StatelessWidget {
  const ReportFoundScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const ReportScreen(type: ReportType.found);
}
