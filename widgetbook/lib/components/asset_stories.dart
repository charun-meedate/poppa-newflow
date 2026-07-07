import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

// ------------------------------- Icon -------------------------------

final WidgetbookComponent iconComponent = WidgetbookComponent(
  name: 'Icon',
  useCases: [
    WidgetbookUseCase(name: 'Lucide sample', builder: _iconGallery),
  ],
);

Widget _iconGallery(BuildContext context) {
  const sample = <(String, IconData)>[
    ('search', LucideIcons.search),
    ('x', LucideIcons.x),
    ('arrowLeft', LucideIcons.arrowLeft),
    ('chevronDown', LucideIcons.chevronDown),
    ('circleCheck', LucideIcons.circleCheck),
    ('home', LucideIcons.home),
    ('user', LucideIcons.user),
    ('settings', LucideIcons.settings),
    ('bell', LucideIcons.bell),
    ('heart', LucideIcons.heart),
    ('trash2', LucideIcons.trash2),
    ('mapPinned', LucideIcons.mapPinned),
  ];
  const colors = <(String, Color)>[
    ('primary', PoppaColors.iconPrimaryDefault),
    ('secondary', PoppaColors.iconSecondaryDefault),
    ('brand', PoppaColors.iconBrandDefault),
    ('success', PoppaColors.iconSuccessDefault),
    ('danger', PoppaColors.iconDangerDefault),
  ];

  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sizes (sm 20 · md 24) — color tokens',
              style: PoppaTypography.bodySmBold
                  .copyWith(color: PoppaColors.textSecondaryDefault)),
          const SizedBox(height: PoppaSpacing.s16),
          Wrap(
            spacing: PoppaSpacing.s24,
            runSpacing: PoppaSpacing.s16,
            children: [
              for (final c in colors)
                Row(mainAxisSize: MainAxisSize.min, children: [
                  PoppaIcon(LucideIcons.circleCheck, color: c.$2),
                  const SizedBox(width: PoppaSpacing.s4),
                  Text(c.$1, style: PoppaTypography.bodyXsRegular),
                ]),
            ],
          ),
          const SizedBox(height: PoppaSpacing.s24),
          Wrap(
            spacing: PoppaSpacing.s24,
            runSpacing: PoppaSpacing.s16,
            children: [
              for (final s in sample)
                SizedBox(
                  width: 72,
                  child: Column(children: [
                    PoppaIcon(s.$2),
                    const SizedBox(height: PoppaSpacing.s4),
                    Text(s.$1,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: PoppaTypography.bodyXsRegular
                            .copyWith(color: PoppaColors.textTertiaryDefault)),
                  ]),
                ),
            ],
          ),
        ],
      ),
    ),
  );
}

// ------------------------------- Logo -------------------------------

final WidgetbookComponent logoComponent = WidgetbookComponent(
  name: 'Logo',
  useCases: [
    WidgetbookUseCase(name: 'Variants', builder: _logoGallery),
  ],
);

Widget _logoGallery(BuildContext context) {
  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Wrap(
        spacing: PoppaSpacing.s32,
        runSpacing: PoppaSpacing.s32,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: const [
          _Labeled('Horizontal', PoppaLogo(height: 48)),
          _Labeled('Vertical', PoppaLogo(variant: PoppaLogoVariant.vertical, height: 72)),
          _Labeled('Mark', PoppaLogo(variant: PoppaLogoVariant.mark, height: 56)),
          _Labeled('App icon', PoppaLogo(variant: PoppaLogoVariant.appIcon, height: 64)),
        ],
      ),
    ),
  );
}

// ------------------------------- Brand logo -------------------------------

final WidgetbookComponent brandLogoComponent = WidgetbookComponent(
  name: 'Brand logo',
  useCases: [
    WidgetbookUseCase(name: 'Social & payment', builder: _brandGallery),
  ],
);

Widget _brandGallery(BuildContext context) {
  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Wrap(
        spacing: PoppaSpacing.s24,
        runSpacing: PoppaSpacing.s24,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final b in PoppaBrand.values)
            SizedBox(
              width: 96,
              child: Column(children: [
                PoppaBrandLogo(b, height: 28),
                const SizedBox(height: PoppaSpacing.s6),
                Text(b.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PoppaTypography.bodyXsRegular
                        .copyWith(color: PoppaColors.textTertiaryDefault)),
              ]),
            ),
        ],
      ),
    ),
  );
}

// ------------------------------- Flag -------------------------------

final WidgetbookComponent flagComponent = WidgetbookComponent(
  name: 'Country flag',
  useCases: [
    WidgetbookUseCase(name: 'Samples', builder: _flagGallery),
  ],
);

Widget _flagGallery(BuildContext context) {
  const codes = ['TH', 'US', 'GB', 'JP', 'KR', 'CN', 'SG', 'MY', 'VN', 'FR', 'DE', 'AU'];
  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Wrap(
        spacing: PoppaSpacing.s16,
        runSpacing: PoppaSpacing.s16,
        children: [
          for (final c in codes)
            Column(mainAxisSize: MainAxisSize.min, children: [
              PoppaFlag(c, size: 32),
              const SizedBox(height: PoppaSpacing.s4),
              Text(c, style: PoppaTypography.bodyXsRegular),
            ]),
        ],
      ),
    ),
  );
}

// ------------------------------- Photo tile (Camera roll) ------------------

final WidgetbookComponent photoTileComponent = WidgetbookComponent(
  name: 'Photo tile (Camera roll)',
  useCases: [
    WidgetbookUseCase(name: 'Selection states', builder: (_) => const _PhotoTiles()),
  ],
);

class _PhotoTiles extends StatelessWidget {
  const _PhotoTiles();
  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceStrongPrimary,
      child: Padding(
        padding: const EdgeInsets.all(PoppaSpacing.s16),
        child: GridView.count(
          crossAxisCount: 3,
          mainAxisSpacing: 1,
          crossAxisSpacing: 1,
          children: const [
            PoppaPhotoTile(),
            PoppaPhotoTile(selectionNumber: 1),
            PoppaPhotoTile(selectionNumber: 2),
            PoppaPhotoTile(enabled: false),
            PoppaPhotoTile(duration: '0:15'),
            PoppaPhotoTile(),
          ],
        ),
      ),
    );
  }
}

// ------------------------------- Image -------------------------------

final WidgetbookComponent imageComponent = WidgetbookComponent(
  name: 'Image',
  useCases: [
    WidgetbookUseCase(name: 'Placeholder & shapes', builder: _imageGallery),
    WidgetbookUseCase(name: 'Participants stack', builder: _participants),
  ],
);

Widget _imageGallery(BuildContext context) {
  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Wrap(
        spacing: PoppaSpacing.s24,
        runSpacing: PoppaSpacing.s24,
        children: const [
          _Labeled('Avatar placeholder', PoppaImage.avatar(size: 96)),
          _Labeled('Square placeholder',
              SizedBox(width: 96, height: 96, child: PoppaImage())),
          _Labeled('Rounded 12',
              SizedBox(width: 96, height: 96, child: PoppaImage(radius: 12))),
          _Labeled('16:9 cover',
              SizedBox(width: 160, child: PoppaImage(aspectRatio: 16 / 9, radius: 12))),
        ],
      ),
    ),
  );
}

Widget _participants(BuildContext context) {
  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: Center(
      child: PoppaParticipants(
        avatars: const [null, null, null],
        moreCount: 5,
      ),
    ),
  );
}

class _Labeled extends StatelessWidget {
  const _Labeled(this.label, this.child);
  final String label;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        child,
        const SizedBox(height: PoppaSpacing.s6),
        Text(label,
            style: PoppaTypography.bodyXsRegular
                .copyWith(color: PoppaColors.textTertiaryDefault)),
      ],
    );
  }
}

// ------------------------------- Status bar -------------------------------

final WidgetbookComponent statusBarComponent = WidgetbookComponent(
  name: 'Status bar',
  useCases: [
    WidgetbookUseCase(name: 'Light / Dark', builder: _statusBar),
  ],
);

Widget _statusBar(BuildContext context) {
  return ColoredBox(
    color: PoppaColors.surfaceMainSecondary,
    child: Padding(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('onLight (over light surface)'),
          const SizedBox(height: PoppaSpacing.s8),
          ColoredBox(
            color: PoppaColors.surfaceMainPrimary,
            child: const SizedBox(width: 390, child: PoppaStatusBar(showNotch: true)),
          ),
          const SizedBox(height: PoppaSpacing.s24),
          const Text('onDark (over dark surface)'),
          const SizedBox(height: PoppaSpacing.s8),
          ColoredBox(
            color: PoppaColors.surfaceStrongPrimary,
            child: const SizedBox(
              width: 390,
              child: PoppaStatusBar(style: PoppaStatusBarStyle.onDark, showNotch: true),
            ),
          ),
        ],
      ),
    ),
  );
}
