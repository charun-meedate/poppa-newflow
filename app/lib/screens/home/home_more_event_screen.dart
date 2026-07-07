import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../widgets/event_poster_card.dart';
import '../join_event/join_event_screen.dart';
import '../search/search_discover_screen.dart';

/// Home — "ดูเพิ่มเติม" event listing grid (Figma 1:10872). A search top bar and
/// a 3-column grid of event poster cards.
class HomeMoreEventScreen extends StatelessWidget {
  const HomeMoreEventScreen({super.key, this.title = 'มาราธอน'});

  final String title;

  static const _posters = [
    'home_poster0.png', 'home_poster1.png', 'home_poster2.png',
    'home_poster3.png', 'home_poster4.png', 'home_poster5.png',
    'home_poster6.png', 'home_poster7.png', 'home_poster8.png',
    'home_poster9.png', 'home_poster10.png', 'home_poster11.png',
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: title,
            alignment: PoppaTopNavAlignment.center,
            leadingIcon: LucideIcons.arrowLeft,
            trailingIcon: LucideIcons.search,
            onLeading: () => Navigator.of(context).maybePop(),
            onTrailing: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SearchDiscoverScreen())),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              child: Wrap(
                spacing: PoppaSpacing.s12,
                runSpacing: PoppaSpacing.s16,
                children: [
                  for (int i = 0; i < _posters.length; i++)
                    EventPosterCard(
                      poster: AssetImage('assets/illustrations/${_posters[i]}'),
                      title: 'Active lifestyle event',
                      date: '21 ธ.ค. 25',
                      width: 111.33,
                      posterHeight: 148,
                      earlyBird: i == 0,
                      titleStyle: PoppaTypography.bodySmMedium
                          .copyWith(color: PoppaColors.textPrimaryDefault),
                      onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const JoinEventScreen())),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
