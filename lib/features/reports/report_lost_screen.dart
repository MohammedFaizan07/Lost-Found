import 'package:material_ui/material_ui.dart';

import 'report_screen.dart';

class ReportLostScreen extends StatelessWidget {
  const ReportLostScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const ReportScreen(type: ReportType.lost);
}
