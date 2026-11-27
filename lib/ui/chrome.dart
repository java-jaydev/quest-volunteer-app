import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';

class PhoneFrame extends StatelessWidget {
  const PhoneFrame({
    super.key,
    required this.child,
    this.background = AppColors.background,
    this.navIndex,
  });

  final Widget child;
  final Color background;
  final int? navIndex;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      child: Column(
        children: [
          const StatusBar(),
          Expanded(child: child),
          if (navIndex != null) CitizenNav(index: navIndex!),
          const HomeIndicator(),
        ],
      ),
    );
  }
}

class StatusBar extends StatelessWidget {
  const StatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(22, 14, 18, 6),
      child: Row(
        children: [
          Text(
            '9:41',
            style: TextStyle(
              fontFamily: AppText.family,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.text,
            ),
          ),
          Spacer(),
          Icon(LucideIcons.signal, size: 15, color: AppColors.text),
          SizedBox(width: 5),
          Icon(LucideIcons.wifi, size: 15, color: AppColors.text),
          SizedBox(width: 5),
          Icon(LucideIcons.batteryFull, size: 18, color: AppColors.text),
        ],
      ),
    );
  }
}

class HomeIndicator extends StatelessWidget {
  const HomeIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 18,
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.text,
            borderRadius: BorderRadius.all(Radius.circular(3)),
          ),
          child: SizedBox(width: 128, height: 5),
        ),
      ),
    );
  }
}

class CitizenNav extends StatelessWidget {
  const CitizenNav({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: NavigationBar(
        selectedIndex: index,
        height: 58,
        backgroundColor: AppColors.background,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (value) {
          const routes = ['/home', '/records', '/centers', '/profile'];
          final navigator = Navigator.of(context);
          if (value == index) return;
          navigator.pushReplacementNamed(routes[value]);
        },
        destinations: const [
          NavigationDestination(icon: Icon(LucideIcons.house), label: '홈'),
          NavigationDestination(
            icon: Icon(LucideIcons.clipboardList),
            label: '내 기록',
          ),
          NavigationDestination(icon: Icon(LucideIcons.landmark), label: '기관'),
          NavigationDestination(icon: Icon(LucideIcons.userRound), label: '마이'),
        ],
      ),
    );
  }
}

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        final navigator = Navigator.of(context);
        if (navigator.canPop()) navigator.pop();
      },
      icon: const Icon(LucideIcons.chevronLeft, size: 24, color: AppColors.text),
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
    );
  }
}

class ModeTitle extends StatelessWidget {
  const ModeTitle({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          const AppBackButton(),
          Expanded(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: AppText.caption.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 36),
        ],
      ),
    );
  }
}

class ChoicePills extends StatelessWidget {
  const ChoicePills({
    super.key,
    required this.labels,
    required this.selected,
  });

  final List<String> labels;
  final int selected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (var i = 0; i < labels.length; i++)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: i == selected ? AppColors.chip : AppColors.background,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: i == selected ? AppColors.chip : AppColors.line,
              ),
            ),
            child: Text(
              labels[i],
              style: AppText.caption.copyWith(
                color: i == selected ? Colors.white : AppColors.secondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

class ActivityBadge extends StatelessWidget {
  const ActivityBadge({
    super.key,
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: foreground, size: 22),
    );
  }
}

class SoftChip extends StatelessWidget {
  const SoftChip({
    super.key,
    required this.label,
    required this.color,
    required this.background,
    this.icon,
  });

  final String label;
  final Color color;
  final Color background;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: AppText.micro.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
