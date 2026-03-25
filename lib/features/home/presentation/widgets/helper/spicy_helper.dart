import 'package:flutter/material.dart';
import 'package:pizza_app/features/home/presentation/themes/modal_theme.dart';

class SpicySelector extends StatefulWidget {
  final int initialSpicy;
  final ValueChanged<int>? onChanged;

  const SpicySelector({
    super.key,
    required this.initialSpicy,
    this.onChanged,
  });

  @override
  State<SpicySelector> createState() => _SpicySelectorState();
}

class _SpicySelectorState extends State<SpicySelector> {
  late int _selectedSpicy;

  @override
  void initState() {
    super.initState();
    _selectedSpicy = widget.initialSpicy;
  }

  Widget _spicyOption(int level, String label, Color color) {
    final bool isSelected = _selectedSpicy == level;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedSpicy = level);
        widget.onChanged?.call(_selectedSpicy);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: isSelected ? const Color(0xFF1A1A2E) : Colors.grey[100],
          border: Border.all(
            color: isSelected ? const Color(0xFF1A1A2E) : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: ModalTextStyles.spicyLabel.copyWith(
            color: isSelected ? Colors.white : Colors.grey[600], // color shows on text when selected
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Spicy Level', style: ModalTextStyles.spicyLabel),
        const SizedBox(height: 8),
        Row(
          children: [
            _spicyOption(1, 'NORMAL', Colors.orange),
            const SizedBox(width: 8),
            _spicyOption(2, 'SPICY', Colors.red),
            const SizedBox(width: 8),
            _spicyOption(3, 'VERY SPICY', Colors.red.shade800),
          ],
        ),
      ],
    );
  }
}