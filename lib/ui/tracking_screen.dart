import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';
import 'package:neighborhood_quest/ui/chrome.dart';
import 'package:neighborhood_quest/ui/map_sketch.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneFrame(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const AppBackButton(),
                const SizedBox(width: 6),
                SoftChip(
                  label: '진행 중',
                  color: AppColors.accentDark,
                  background: AppColors.accentSoft,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    '중앙공원 아침 산책',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.bodyStrong,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const NeighborhoodMap(scene: MapScene.tracking, height: 210),
            const SizedBox(height: 22),
            const Text('00:42:18', style: AppText.timer),
            const SizedBox(height: 6),
            const Text('지금까지 2.1km를 걸었어요.', style: AppText.sub),
            const SizedBox(height: 18),
            const _CheckRow(done: true, title: '체크인 1', trailing: '완료'),
            const _CheckRow(done: false, title: '체크인 2', trailing: '남음 80m'),
            const Spacer(),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(LucideIcons.camera, size: 18),
              label: const Text('사진 촬영'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _QuietButton(icon: LucideIcons.pause, label: '일시정지')),
                const SizedBox(width: 10),
                Expanded(child: _QuietButton(icon: LucideIcons.check, label: '완료')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({
    required this.done,
    required this.title,
    required this.trailing,
  });

  final bool done;
  final String title;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    final color = done ? AppColors.accent : AppColors.tertiary;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            done ? LucideIcons.circleCheck : LucideIcons.circle,
            size: 20,
            color: color,
          ),
          const SizedBox(width: 8),
          Text(title, style: AppText.body.copyWith(color: done ? AppColors.text : AppColors.secondary)),
          const Spacer(),
          Text(
            trailing,
            style: AppText.caption.copyWith(color: done ? AppColors.accentDark : AppColors.secondary),
          ),
        ],
      ),
    );
  }
}

class _QuietButton extends StatelessWidget {
  const _QuietButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: OutlinedButton.icon(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.section,
          side: BorderSide.none,
          foregroundColor: AppColors.text,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        icon: Icon(icon, size: 16),
        label: Text(label),
      ),
    );
  }
}
