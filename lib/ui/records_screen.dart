import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';
import 'package:neighborhood_quest/ui/chrome.dart';

class RecordsScreen extends StatelessWidget {
  const RecordsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneFrame(
      navIndex: 1,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        children: [
          const Text('내 기록', style: AppText.caption),
          const SizedBox(height: 6),
          const Text('7시간 30분', style: AppText.display),
          const SizedBox(height: 6),
          const Text('이번 달에 승인된 봉사시간이에요.', style: AppText.sub),
          const SizedBox(height: 16),
          const Wrap(
            spacing: 8,
            children: [
              SoftChip(
                label: '3회 완료',
                color: AppColors.accentDark,
                background: AppColors.section,
                icon: LucideIcons.circleCheck,
              ),
              SoftChip(
                label: '1건 심사 중',
                color: AppColors.pending,
                background: AppColors.section,
                icon: LucideIcons.hourglass,
              ),
            ],
          ),
          const SizedBox(height: 14),
          const ChoicePills(labels: ['전체', '승인 완료', '심사 중'], selected: 0),
          const SizedBox(height: 8),
          const _RecordRow(
            icon: LucideIcons.sprout,
            iconBackground: AppColors.accentSoft,
            iconColor: AppColors.accentDark,
            title: '중앙공원 아침 산책',
            org: '늘푸른구 자원봉사센터',
            meta: '11월 26일 · 1시간 · 1365 입력 예정',
            status: '승인 완료',
            pending: false,
          ),
          const _RecordRow(
            icon: LucideIcons.recycle,
            iconBackground: AppColors.plogSoft,
            iconColor: AppColors.plog,
            title: '마을 플로깅',
            org: '동 주민센터',
            meta: '11월 22일 · 1시간 30분',
            status: '승인 완료',
            pending: false,
          ),
          const _RecordRow(
            icon: LucideIcons.shield,
            iconBackground: AppColors.patrolSoft,
            iconColor: AppColors.patrol,
            title: '등굣길 안전 동행',
            org: '늘푸른초등학교',
            meta: '11월 20일 · 1시간',
            status: '심사 중',
            pending: true,
          ),
        ],
      ),
    );
  }
}

class _RecordRow extends StatelessWidget {
  const _RecordRow({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.org,
    required this.meta,
    required this.status,
    required this.pending,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String org;
  final String meta;
  final String status;
  final bool pending;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                const SizedBox(height: 4),
                Text(meta, style: AppText.micro.copyWith(color: AppColors.tertiary)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          SoftChip(
            label: status,
            color: pending ? AppColors.pending : AppColors.accentDark,
            background: pending ? AppColors.pendingSoft : AppColors.accentSoft,
          ),
        ],
      ),
    );
  }
}
