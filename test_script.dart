import 'dart:io';

void main() {
  Directory dir = Directory('C:\\flutter_project\\barber_pp\\lib');
  List<FileSystemEntity> files = dir.listSync(recursive: true);

  for (var file in files) {
    if (file is File &&
        file.path.endsWith('.dart') &&
        !file.path.contains('app_colors.dart') &&
        !file.path.contains('provider_nav_bar.dart') &&
        !file.path.contains('customer_nav_bar.dart') &&
        !file.path.contains('confirmation_dialog.dart')) {
      String content = file.readAsStringSync();

      bool hasChanges = false;

      String newContent = content.replaceAll(
          'backgroundColor: const Color(0xFFF9F9FB)',
          'backgroundColor: AppColors.background');
      newContent = newContent.replaceAll(
          'backgroundColor: const Color(0xffF8F5F5)',
          'backgroundColor: AppColors.background');
      newContent = newContent.replaceAll('backgroundColor: AppColors.white',
          'backgroundColor: AppColors.background');
      newContent = newContent.replaceAll('backgroundColor: Colors.white',
          'backgroundColor: AppColors.background');

      if (content != newContent &&
          !newContent.contains(
              "import 'package:barber_app/core/theme/app_colors.dart';")) {
        // Need to make sure import exists
        // Most screens should have it, but just in case
        print('Could not ensure AppColors import for: \${file.path}');
        file.writeAsStringSync(newContent);
        print('Updated: \${file.path}');
      } else if (content != newContent) {
        file.writeAsStringSync(newContent);
        print('Updated: \${file.path}');
      }
    }
  }
}
