import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_text_styles.dart';
import 'package:jatra_flow/core/widgets/primary_button.dart';

class VisitorMap extends StatelessWidget {
  const VisitorMap({super.key});

  static const _spots = [
    'Durbar Marg Terrace · 4 min walk',
    'Basantapur Square · 7 min walk',
    'Indrachowk Corner · 12 min walk',
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final panel = BoxDecoration(
      color: colors.surface,
      border: Border.all(color: colors.outlineVariant),
      borderRadius: BorderRadius.circular(10),
    );
    final scale = MediaQuery.sizeOf(context).width / 390;

    Widget coverMapArtwork(double x, double y, double w, double h) {
      return Positioned(
        left: x * scale,
        top: y * scale,
        width: w * scale,
        height: h * scale,
        child: Container(color: colors.surface),
      );
    }

    return Column(
      children: [
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: Image.asset(
                  'assets/images/map/map_scene.png',
                  fit: BoxFit.fitWidth,
                  semanticLabel: 'Sample crowd map. Makhan Tole low, Kel Tole critical, Basantapur Chowk moderate, Indrachowk high, Asan Tole unknown.',
                ),
              ),
              coverMapArtwork(261, 15, 115, 27),
              coverMapArtwork(323, 89, 52, 157),
              Positioned(
                top: 12,
                right: 16,
                child: Container(
                  decoration: panel,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: Text('Sample map', style: AppTextStyles.helper),
                ),
              ),
              Positioned(
                top: 50,
                left: 16,
                child: Image.asset(
                  'assets/images/map/crowd_legend.png',
                  width: 105,
                  height: 151,
                  filterQuality: FilterQuality.high,
                  semanticLabel: 'Crowd level: green low, gold moderate, orange high, red critical, grey unknown.',
                ),
              ),
              Positioned(
                bottom: 12,
                left: 16,
                right: 16,
                child: PrimaryButton(label: 'Find me a spot', onPressed: () {}),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: panel,
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              Text(
                '${_spots.length} viewpoints near you',
                style: AppTextStyles.heading.copyWith(fontSize: 21),
              ),
              Text(
                'Best now: ${_spots.first}',
                style: AppTextStyles.subheading,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
