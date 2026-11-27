import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';
import 'package:neighborhood_quest/ui/chrome.dart';

class CentersScreen extends StatelessWidget {
  const CentersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneFrame(
      navIndex: 2,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        children: [
          const Text('기관', style: AppText.display),
          const SizedBox(height: 8),
          const Text('퀘스트를 열고 증빙을 확인하는 화면이에요.', style: AppText.sub),
          const SizedBox(height: 20),
          _Link(
            icon: LucideIcons.flag,
            title: '퀘스트 등록',
            subtitle: '늘푸른구 자원봉사센터',
            onTap: () => Navigator.of(context).pushNamed('/create'),
          ),
          _Link(
            icon: LucideIcons.circleCheck,
            title: '증빙 승인',
            subtitle: '중앙공원 아침 산책',
            onTap: () => Navigator.of(context).pushNamed('/approval'),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneFrame(
      navIndex: 3,
      child: const Padding(
        padding: EdgeInsets.fromLTRB(20, 8, 20, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('마이', style: AppText.display),
            SizedBox(height: 18),
            Text('김하늘', style: AppText.title),
            SizedBox(height: 6),
            Text('시민 · 늘푸른구', style: AppText.sub),
          ],
        ),
      ),
    );
  }
}

class _Link extends StatelessWidget {
  const _Link({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            ActivityBadge(
              icon: icon,
              background: AppColors.accentSoft,
              foreground: AppColors.accentDark,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppText.bodyStrong),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppText.caption),
                ],
              ),
            ),
            const Icon(LucideIcons.chevronRight, size: 18, color: AppColors.tertiary),
          ],
        ),
      ),
    );
  }
}
