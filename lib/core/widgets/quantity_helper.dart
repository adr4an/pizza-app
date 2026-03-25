import 'package:flutter/material.dart';

class QuantityHelper extends StatefulWidget {
  final int initialQuantity;
  final ValueChanged<int>? onChanged;

  const QuantityHelper({
    super.key,
    this.initialQuantity = 1,
    this.onChanged,
  });

  @override
  State<QuantityHelper> createState() => _QuantityHelperState();
}

class _QuantityHelperState extends State<QuantityHelper> {
  late int _quantity;

  @override
  void initState() {
    super.initState();
    _quantity = widget.initialQuantity;
  }

  void _increment() {
    if (_quantity < 9) {
      setState(() => _quantity++);
      widget.onChanged?.call(_quantity);
    }
  }

  void _decrement() {
    if (_quantity > 1) {
      setState(() => _quantity--);
      widget.onChanged?.call(_quantity);
    }
  }

@override
Widget build(BuildContext context) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(30),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Minus — outlined
        OutlinedButton(
          onPressed: _decrement,
          style: OutlinedButton.styleFrom(
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(8),
            side: BorderSide(color: Colors.grey[400]!),
          ),
          child: const Icon(Icons.remove, size: 16, color: Colors.black),
        ),

        // Quantity
        Text(
          '$_quantity',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        // Plus — solid orange
        ElevatedButton(
          onPressed: _increment,
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(8),
            backgroundColor: Colors.deepOrange,
            elevation: 0,
          ),
          child: const Icon(Icons.add, size: 16, color: Colors.white),
        ),
      ],
    ),
  );
}
}