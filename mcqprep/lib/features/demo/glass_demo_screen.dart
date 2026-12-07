import 'package:flutter/material.dart';

import '../../ui/glass/glass_app_bar.dart';
import '../../ui/glass/glass_bottom_nav_bar.dart';
import '../../ui/glass/glass_bottom_sheet.dart';
import '../../ui/glass/glass_button.dart';
import '../../ui/glass/glass_chip.dart';
import '../../ui/glass/glass_container.dart';
import '../../ui/glass/glass_dialog.dart';
import '../../ui/glass/glass_option_tile.dart';
import '../../ui/glass/glass_progress_ring.dart';
import '../../ui/glass/glass_text_field.dart';
import '../../ui/theme/app_theme.dart';

class GlassDemoScreen extends StatefulWidget {
  const GlassDemoScreen({super.key});

  @override
  State<GlassDemoScreen> createState() => _GlassDemoScreenState();
}

class _GlassDemoScreenState extends State<GlassDemoScreen> {
  int _selectedTab = 0;
  bool _selectedChip = true;
  GlassOptionState _optionState = GlassOptionState.idle;
  final TextEditingController _searchController = TextEditingController();

  static const _navItems = [
    GlassNavItem(label: 'Home', icon: Icons.home_rounded),
    GlassNavItem(label: 'Practice', icon: Icons.bolt_rounded),
    GlassNavItem(label: 'History', icon: Icons.history_rounded),
    GlassNavItem(label: 'Report', icon: Icons.insights_rounded),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      appBar: const GlassAppBar(
        title: 'QuizGlass',
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 4),
            child: Icon(Icons.blur_on_rounded, color: QuizGlassColors.cyan),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  width > 700 ? 32 : 20,
                  24,
                  width > 700 ? 32 : 20,
                  116,
                ),
                sliver: SliverList.list(
                  children: [
                    _buildHeading(context),
                    const SizedBox(height: 22),
                    _buildHeroCard(context),
                    const SizedBox(height: 26),
                    _buildSectionTitle(context, 'Glass surfaces'),
                    const SizedBox(height: 12),
                    _buildSurfaceCard(context),
                    const SizedBox(height: 24),
                    _buildSectionTitle(context, 'Buttons & filters'),
                    const SizedBox(height: 12),
                    _buildControls(context),
                    const SizedBox(height: 24),
                    _buildSectionTitle(context, 'Progress & answers'),
                    const SizedBox(height: 12),
                    _buildProgressAndOptions(context),
                    const SizedBox(height: 24),
                    _buildSectionTitle(context, 'Glass text field'),
                    const SizedBox(height: 12),
                    GlassTextField(
                      controller: _searchController,
                      hintText: 'Search your question banks',
                      prefixIcon: Icons.search_rounded,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Offline by design · Your study data stays on this device',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: GlassBottomNavBar(
        items: _navItems,
        selectedIndex: _selectedTab,
        onSelected: (index) => setState(() => _selectedTab = index),
      ),
    );
  }

  Widget _buildHeading(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'A clearer way\nto prepare.',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 10),
        Text(
          'Your personal exam studio, made of glass.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: QuizGlassColors.mutedText,
              ),
        ),
      ],
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      radius: 28,
      blur: 24,
      child: Row(
        children: [
          const GlassProgressRing(progress: 0.72, size: 84),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your momentum', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  'You’re building a steady study rhythm.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(title, style: Theme.of(context).textTheme.titleLarge);
  }

  Widget _buildSurfaceCard(BuildContext context) {
    return GlassContainer(
      onTap: () => _showBottomSheet(context),
      padding: const EdgeInsets.all(18),
      radius: 22,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: QuizGlassColors.cyan.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.auto_awesome, color: QuizGlassColors.cyan),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Soft, layered glass', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 3),
                Text(
                  'Tap to preview the glass bottom sheet',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const Icon(Icons.expand_less_rounded),
        ],
      ),
    );
  }

  Widget _buildControls(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        GlassButton(
          label: 'Primary action',
          icon: Icons.play_arrow_rounded,
          emphasized: true,
          onPressed: () => _showDialog(context),
        ),
        GlassButton(
          label: 'Secondary',
          icon: Icons.tune_rounded,
          onPressed: () => _showBottomSheet(context),
        ),
        GlassChip(
          label: 'Selected',
          selected: _selectedChip,
          onSelected: (value) => setState(() => _selectedChip = value),
          icon: Icons.check_rounded,
        ),
        const GlassChip(label: 'All chapters', selected: false),
      ],
    );
  }

  Widget _buildProgressAndOptions(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final options = [
      (label: 'A', text: 'Keep a consistent daily practice'),
      (label: 'B', text: 'Wait until the night before'),
      (label: 'C', text: 'Skip the explanations'),
    ];

    return Column(
      children: [
        GlassContainer(
          padding: const EdgeInsets.all(16),
          radius: 20,
          child: Row(
            children: [
              const Icon(Icons.auto_graph_rounded, color: QuizGlassColors.teal),
              const SizedBox(width: 12),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: const LinearProgressIndicator(
                    value: 0.64,
                    minHeight: 8,
                    backgroundColor: Color(0x334D5A78),
                    valueColor: AlwaysStoppedAnimation(QuizGlassColors.teal),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text('64%', style: Theme.of(context).textTheme.labelLarge),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (final option in options.take(width > 700 ? 3 : 2))
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassOptionTile(
              label: option.label,
              text: option.text,
              state: _stateFor(option.label),
              onTap: () => setState(() {
                _optionState = switch (option.label) {
                  'A' => GlassOptionState.correct,
                  'B' => GlassOptionState.wrong,
                  _ => GlassOptionState.selected,
                };
              }),
            ),
          ),
      ],
    );
  }

  GlassOptionState _stateFor(String label) {
    if (_optionState == GlassOptionState.idle) return GlassOptionState.idle;
    if (label == 'A' && _optionState == GlassOptionState.correct) {
      return GlassOptionState.correct;
    }
    if (label == 'B' && _optionState == GlassOptionState.wrong) {
      return GlassOptionState.wrong;
    }
    if (label == 'C' && _optionState == GlassOptionState.selected) {
      return GlassOptionState.selected;
    }
    return GlassOptionState.idle;
  }

  Future<void> _showDialog(BuildContext context) {
    return GlassDialog.show<void>(
      context: context,
      title: 'Ready to focus?',
      content: const Text(
        'This is a preview of the confirmation dialog used throughout QuizGlass.',
      ),
      actions: [
        GlassButton(
          label: 'Not now',
          onPressed: () => Navigator.of(context).pop(),
        ),
        GlassButton(
          label: 'Let’s go',
          emphasized: true,
          onPressed: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('You’re all set to begin.')),
            );
          },
        ),
      ],
    );
  }

  Future<void> _showBottomSheet(BuildContext context) {
    return GlassBottomSheet.show<void>(
      context: context,
      title: 'Your study space',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'A calm, distraction-free surface for your next study session.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
          GlassButton(
            label: 'Close preview',
            icon: Icons.check_rounded,
            emphasized: true,
            onPressed: () => Navigator.of(context).pop(),
            expand: true,
          ),
        ],
      ),
    );
  }
}
