import 'package:material_ui/material_ui.dart';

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
    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      onSubmitted: (String value) => widget.onSubmitted(value),
      decoration: InputDecoration(
        hintText: 'دور على وصفة... زي chicken أو pasta',
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: IconButton(
          tooltip: 'بحث',
          onPressed: _submit,
          icon: const Icon(Icons.arrow_forward_rounded),
        ),
      ),
    );
  }
}
