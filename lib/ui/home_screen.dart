import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';
import 'package:neighborhood_quest/ui/chrome.dart';
import 'package:neighborhood_quest/ui/map_sketch.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneFrame(
      navIndex: 0,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        children: [
          Row(
            children: [
              const Text(
                '늘푸른구',
                style: TextStyle(
                  fontFamily: AppText.family,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(width: 2),
              const Icon(LucideIcons.chevronDown, size: 18, color: AppColors.text),
              const Spacer(),
              InkWell(
                onTap: () => Navigator.of(context).pushReplacementNamed('/profile'),
                customBorder: const CircleBorder(),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.line),
                  ),
                  child: const Icon(LucideIcons.userRound, size: 18, color: AppColors.text),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text('근처에서 할 수 있는\n퀘스트 3개', style: AppText.display),
          const SizedBox(height: 8),
          Text(
            '가벼운 산책부터 안전 동행까지, 오늘 바로 참여할 수 있어요.',
            style: AppText.sub.copyWith(fontSize: 13.5),
          ),
          const SizedBox(height: 16),
          const _SearchField(),
          const SizedBox(height: 14),
          const ChoicePills(labels: ['전체', '산책', '순찰', '오늘'], selected: 0),
          const SizedBox(height: 14),
          const NeighborhoodMap(scene: MapScene.home, height: 168),
          const SizedBox(height: 22),
          const Text('근처 퀘스트', style: AppText.section),
          const SizedBox(height: 6),
          _QuestRow(
            icon: LucideIcons.sprout,
            iconBackground: AppColors.accentSoft,
            iconColor: AppColors.accentDark,
            title: '중앙공원 아침 산책',
            org: '늘푸른구 자원봉사센터',
            time: '오늘 07:00-08:00',
            remain: '잔여 4명',
            onTap: () => Navigator.of(context).pushNamed('/detail'),
          ),
          _QuestRow(
            icon: LucideIcons.shield,
            iconBackground: AppColors.patrolSoft,
            iconColor: AppColors.patrol,
            title: '등굣길 안전 동행',
            org: '늘푸른초등학교',
            time: '오늘 07:30-08:30',
            remain: '잔여 3명',
          ),
          _QuestRow(
            icon: LucideIcons.recycle,
            iconBackground: AppColors.plogSoft,
            iconColor: AppColors.plog,
            title: '마을 플로깅',
            org: '동 주민센터',
            time: '오늘 09:00-10:30',
            remain: '잔여 5명',
          ),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.line),
      ),
      child: const Row(
        children: [
          Icon(LucideIcons.search, size: 18, color: AppColors.tertiary),
          SizedBox(width: 8),
          Text('동네 퀘스트 검색', style: TextStyle(
            fontFamily: AppText.family,
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppColors.tertiary,
          )),
        ],
      ),
    );
  }
}

class _QuestRow extends StatelessWidget {
  const _QuestRow({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.org,
    required this.time,
    required this.remain,
    this.onTap,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String org;
  final String time;
  final String remain;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            ActivityBadge(icon: icon, background: iconBackground, foreground: iconColor),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppText.bodyStrong),
                  const SizedBox(height: 2),
                  Text(org, style: AppText.caption),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(time, style: AppText.caption),
                const SizedBox(height: 2),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(remain, style: AppText.caption.copyWith(color: AppColors.text)),
                    const Icon(LucideIcons.chevronRight, size: 14, color: AppColors.tertiary),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
