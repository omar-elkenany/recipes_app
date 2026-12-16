import 'package:material_ui/material_ui.dart';

import '../core/i18n/app_strings.dart';

/// خانة البحث. هي StatefulWidget لأنها هي اللي بتملك الـcontroller
/// وهي اللي بتعمله dispose.
class SearchField extends StatefulWidget {
  const SearchField({super.key, required this.onSubmitted});

  final ValueChanged<String> onSubmitted;

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    widget.onSubmitted(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    final AppStrings s = AppStrings.of(context);
    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      onSubmitted: (String value) => widget.onSubmitted(value),
      decoration: InputDecoration(
        hintText: s.searchHint,
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: IconButton(
          tooltip: s.searchTooltip,
          onPressed: _submit,
          icon: const Icon(Icons.arrow_forward_rounded),
        ),
      ),
    );
  }
}
