import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('notices'.tr())));
  }
}
