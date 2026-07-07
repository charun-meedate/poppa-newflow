import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import 'catalog/foundations.dart';
import 'components/asset_stories.dart';
import 'components/badge_stories.dart';
import 'components/button_stories.dart';
import 'components/choice_stories.dart';
import 'components/chrome_stories.dart';
import 'components/input_stories.dart';
import 'components/overlay_stories.dart';
import 'components/search_bar_stories.dart';
import 'components/stepper_stories.dart';
import 'components/tab_stories.dart';
import 'components/tag_stories.dart';

void main() => runApp(const PoppaWidgetbook());

/// The Poppa design-system catalog (a "Storybook" for Flutter).
///
/// `Foundations` showcases the raw tokens; `Components` (added as they land)
/// hosts every component with one use-case per Figma variant.
class PoppaWidgetbook extends StatelessWidget {
  const PoppaWidgetbook({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      addons: [
        MaterialThemeAddon(
          themes: [
            WidgetbookTheme(name: 'Poppa Light', data: PoppaTheme.light),
          ],
        ),
        AlignmentAddon(),
        TextScaleAddon(initialScale: 1),
        ZoomAddon(),
        InspectorAddon(),
      ],
      directories: [
        WidgetbookCategory(
          name: 'Foundations',
          children: [
            WidgetbookComponent(
              name: 'Colors',
              useCases: [
                WidgetbookUseCase(
                  name: 'Semantic (129)',
                  builder: (_) => const ColorsCatalog(tier: ColorTier.semantic),
                ),
                WidgetbookUseCase(
                  name: 'Alias (106)',
                  builder: (_) => const ColorsCatalog(tier: ColorTier.alias),
                ),
                WidgetbookUseCase(
                  name: 'Palette · Global (276)',
                  builder: (_) => const ColorsCatalog(tier: ColorTier.global),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'Typography',
              useCases: [
                WidgetbookUseCase(
                  name: 'All styles (33)',
                  builder: (_) => const TypographyCatalog(),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'Spacing',
              useCases: [
                WidgetbookUseCase(
                  name: 'Scale',
                  builder: (_) => const SpacingCatalog(),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'Radius',
              useCases: [
                WidgetbookUseCase(
                  name: 'Scale',
                  builder: (_) => const RadiusCatalog(),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'Border width',
              useCases: [
                WidgetbookUseCase(
                  name: 'Scale',
                  builder: (_) => const BorderWidthCatalog(),
                ),
              ],
            ),
          ],
        ),
        WidgetbookCategory(
          name: 'Components',
          children: [
            buttonComponent,
            inputComponent,
            tabComponent,
            badgeComponent,
            tagComponent,
            searchBarComponent,
            stepperComponent,
            bottomSheetComponent,
            modalComponent,
            navBarComponent,
            topNavComponent,
            choiceComponent,
            overlayComponent,
          ],
        ),
        WidgetbookCategory(
          name: 'Assets',
          children: [
            logoComponent,
            brandLogoComponent,
            iconComponent,
            flagComponent,
            imageComponent,
            photoTileComponent,
            statusBarComponent,
          ],
        ),
      ],
    );
  }
}
