import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';
import 'package:neighborhood_quest/ui/chrome.dart';
import 'package:neighborhood_quest/ui/map_sketch.dart';

class CreateScreen extends StatelessWidget {
  const CreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneFrame(
      background: AppColors.section,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: ModeTitle(label: '기관 모드 · 늘푸른구 자원봉사센터'),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              children: [
                const Text('새 퀘스트를 등록할까요?', style: AppText.title),
                const SizedBox(height: 18),
                const Text('퀘스트 이름', style: AppText.caption),
                const SizedBox(height: 4),
                const Text('중앙공원 아침 산책', style: AppText.title),
                const SizedBox(height: 16),
                const Row(
                  children: [
                    Expanded(child: _Box(label: '분류', value: '산책', icon: LucideIcons.chevronDown)),
                    SizedBox(width: 10),
                    Expanded(
                      child: _Box(
                        label: '날짜와 시간',
                        value: '12월 3일 07-08시',
                        icon: LucideIcons.calendar,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Expanded(child: _Box(label: '모집 인원', value: '12명')),
                    SizedBox(width: 10),
                    Expanded(child: _Box(label: '예정 시간', value: '1시간')),
                  ],
                ),
                const SizedBox(height: 12),
                const _Box(
                  label: '장소 설명',
                  value: '중앙공원 북문',
                  icon: LucideIcons.mapPin,
                ),
                const SizedBox(height: 14),
                const Text('경로 및 반경 설정', style: AppText.bodyStrong),
                const SizedBox(height: 8),
                const NeighborhoodMap(scene: MapScene.radius, height: 64),
                const SizedBox(height: 14),
                const Text('필요 증빙', style: AppText.bodyStrong),
                const SizedBox(height: 10),
                const Row(
                  children: [
                    Expanded(child: _Proof(label: 'GPS 경로 기록')),
                    SizedBox(width: 8),
                    Expanded(child: _Proof(label: '포토 체크인')),
                    SizedBox(width: 8),
                    Expanded(child: _Proof(label: '현장 사진')),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 6),
            child: Column(
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('안내 문구', style: AppText.bodyStrong),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    '오늘 아침, 공원 둘레를 걸으며 주변 안전을 확인해 주세요.',
                    style: AppText.body,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _noop,
                    child: const Text('등록하기'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void _noop() {}

class _Box extends StatelessWidget {
  const _Box({required this.label, required this.value, this.icon});

  final String label;
  final String value;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.caption),
        const SizedBox(height: 8),
        Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body,
                ),
              ),
              if (icon != null) Icon(icon, size: 16, color: AppColors.tertiary),
            ],
          ),
        ),
      ],
    );
  }
}

class _Proof extends StatelessWidget {
  const _Proof({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(LucideIcons.circleCheck, size: 16, color: AppColors.accent),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.micro.copyWith(color: AppColors.text),
          ),
        ],
      ),
    );
  }
}
