import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';
import 'package:neighborhood_quest/ui/chrome.dart';
import 'package:neighborhood_quest/ui/map_sketch.dart';

class ApprovalScreen extends StatelessWidget {
  const ApprovalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneFrame(
      background: AppColors.section,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: ModeTitle(label: '기관 모드 · 중앙공원 아침 산책'),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
              children: [
                const Text('확인할 증빙이 4건 있어요', style: AppText.title),
                const SizedBox(height: 6),
                const Text('대기 4건, 이미 승인한 건 8건이에요.', style: AppText.sub),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Text('1365 수동 입력용', style: AppText.caption),
                    const Spacer(),
                    const Icon(LucideIcons.fileDown, size: 15, color: AppColors.text),
                    const SizedBox(width: 4),
                    Text(
                      '엑셀 · PDF로 내보내기',
                      style: AppText.micro.copyWith(
                        color: AppColors.text,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const _PersonCard(
                  name: '참여자 A',
                  pending: true,
                  meta: '07:02-08:01  ·  2.3km  ·  사진 2장',
                ),
                const SizedBox(height: 12),
                const _PersonCard(
                  name: '참여자 B',
                  pending: false,
                  meta: '07:02-08:01  ·  2.3km  ·  사진 2장',
                  approvedAt: '승인 완료 · 오늘 08:15',
                ),
                const SizedBox(height: 12),
                const _PersonCard(
                  name: '참여자 C',
                  pending: true,
                  meta: '07:02-08:01  ·  2.3km  ·  사진 2장',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PersonCard extends StatelessWidget {
  const _PersonCard({
    required this.name,
    required this.pending,
    required this.meta,
    this.approvedAt,
  });

  final String name;
  final bool pending;
  final String meta;
  final String? approvedAt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: AppColors.section,
                  shape: BoxShape.circle,
                ),
                child: const Icon(LucideIcons.userRound, size: 16, color: AppColors.secondary),
              ),
              const SizedBox(width: 8),
              Text(name, style: AppText.bodyStrong),
              const Spacer(),
              SoftChip(
                label: pending ? '심사 대기' : '승인 완료',
                color: pending ? AppColors.pending : AppColors.accentDark,
                background: pending ? AppColors.pendingSoft : AppColors.accentSoft,
              ),
            ],
          ),
          const SizedBox(height: 12),
          const SizedBox(
            height: 78,
            child: Row(
              children: [
                Expanded(child: NeighborhoodMap(scene: MapScene.thumb, height: 78)),
                SizedBox(width: 8),
                Expanded(child: ScenicThumb.park()),
                SizedBox(width: 8),
                Expanded(child: ScenicThumb.bag()),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(meta, style: AppText.caption),
          ),
          const SizedBox(height: 12),
          if (pending)
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: FilledButton(
                      onPressed: _noop,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(46),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text('승인'),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: SizedBox(height: 46, child: _HoldButton()),
                ),
              ],
            )
          else
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                approvedAt ?? '',
                style: AppText.caption.copyWith(
                  color: AppColors.accentDark,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

void _noop() {}

class _HoldButton extends StatelessWidget {
  const _HoldButton();

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: _noop,
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.section,
        foregroundColor: AppColors.text,
        side: BorderSide.none,
        minimumSize: const Size.fromHeight(46),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: const Text('보류'),
    );
  }
}
