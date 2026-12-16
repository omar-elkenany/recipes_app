import 'package:material_ui/material_ui.dart';

import '../core/i18n/app_strings.dart';

/// شريط المطابخ: "كل المطابخ" و"مصري".
///
/// الفلترة بالمطبخ بتستخدم باراميتر area في TheMealDB (filter.php?a=Egypt).
class AreaFilterBar extends StatelessWidget {
  const AreaFilterBar({
    super.key,
    required this.selectedArea,
    required this.onSelected,
  });

  final String? selectedArea;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final AppStrings s = AppStrings.of(context);
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: <Widget>[
          ChoiceChip(
            label: Text(s.allCuisines),
            selected: selectedArea == null,
            onSelected: (bool _) => onSelected(null),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            avatar: const Text('🇪🇬'),
            label: Text(s.egyptianCuisine),
            selected: selectedArea == 'Egypt',
            onSelected: (bool _) => onSelected('Egypt'),
          ),
        ],
      ),
    );
  }
}
