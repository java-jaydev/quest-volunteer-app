import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';
import 'package:neighborhood_quest/ui/chrome.dart';
import 'package:neighborhood_quest/ui/map_sketch.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneFrame(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: AppBackButton(),
                ),
                const Text('중앙공원 아침 산책', style: AppText.display),
                const SizedBox(height: 8),
                const Text(
                  '오늘 아침, 공원 둘레를 함께 걸어요.',
                  style: AppText.sub,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('늘푸른구 자원봉사센터', style: AppText.caption),
                    const SizedBox(width: 8),
                    SoftChip(
                      label: '산책',
                      color: AppColors.accentDark,
                      background: AppColors.accentSoft,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const NeighborhoodMap(scene: MapScene.detail, height: 168),
                const SizedBox(height: 18),
                const _InfoRow(
                  icon: LucideIcons.clock,
                  label: '일시',
                  value: '오늘 07:00-08:00',
                ),
                const _InfoRow(
                  icon: LucideIcons.mapPin,
                  label: '장소',
                  value: '중앙공원 북문',
                ),
                const _InfoRow(
                  icon: LucideIcons.timer,
                  label: '예정 시간',
                  value: '1시간',
                ),
                const _InfoRow(
                  icon: LucideIcons.users,
                  label: '모집',
                  value: '12명 · 잔여 4명',
                ),
                const _InfoRow(
                  icon: LucideIcons.camera,
                  label: '증빙',
                  value: 'GPS 경로, 포토 체크인, 현장 사진',
                ),
                const SizedBox(height: 8),
                const Text(
                  '공원 둘레를 걸으며 환경과 안전을 확인하는 이웃 봉사예요.',
                  style: AppText.body,
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.accentSoft,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '1365 봉사시간은 기관 승인 후 담당자가 수동으로 입력해요.',
                    style: AppText.body.copyWith(color: AppColors.accentDark),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 6),
            child: FilledButton(
              onPressed: () => Navigator.of(context).pushNamed('/tracking'),
              child: const Text('참여하기'),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.secondary),
          const SizedBox(width: 8),
          SizedBox(width: 64, child: Text(label, style: AppText.sub)),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: AppText.bodyStrong,
            ),
          ),
        ],
      ),
    );
  }
}
