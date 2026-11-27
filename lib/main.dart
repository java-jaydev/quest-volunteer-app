import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';
import 'package:neighborhood_quest/ui/approval_screen.dart';
import 'package:neighborhood_quest/ui/create_screen.dart';
import 'package:neighborhood_quest/ui/detail_screen.dart';
import 'package:neighborhood_quest/ui/gate_screens.dart';
import 'package:neighborhood_quest/ui/home_screen.dart';
import 'package:neighborhood_quest/ui/records_screen.dart';
import 'package:neighborhood_quest/ui/tracking_screen.dart';

void main() {
  LucideIcons.forceCompileTimeTreeShaking();
  runApp(const DongneQuestApp());
}

class DongneQuestApp extends StatelessWidget {
  const DongneQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '동네퀘스트',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      initialRoute: '/home',
      onGenerateRoute: (settings) {
        final page = switch (settings.name) {
          '/detail' => const DetailScreen(),
          '/tracking' => const TrackingScreen(),
          '/records' => const RecordsScreen(),
          '/centers' => const CentersScreen(),
          '/profile' => const ProfileScreen(),
          '/create' => const CreateScreen(),
          '/approval' => const ApprovalScreen(),
          _ => const HomeScreen(),
        };
        return PageRouteBuilder<void>(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: const Duration(milliseconds: 180),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    );
  }
}
