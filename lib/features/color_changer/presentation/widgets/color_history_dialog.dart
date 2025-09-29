import 'package:flutter/material.dart';

/// Dialog that displays a list of previously generated colors.
class ColorHistoryDialog extends StatelessWidget {
  /// Creates a [ColorHistoryDialog]. Required parameters come first.
  const ColorHistoryDialog({
    required this.colorHistory,
    required this.textColor,
    super.key,
  });

  /// The history of background colors, most recent last.
  final List<Color> colorHistory;

  /// The text color used to style dialog content.
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Color History', style: TextStyle(color: textColor)),
      backgroundColor: Colors.grey[900],
      content: SizedBox(
        width: 300,
        height: 200,
        child: ListView.builder(
          itemCount: colorHistory.length,
          itemBuilder: (context, index) {
            final Color color = colorHistory[colorHistory.length - 1 - index];
            return ListTile(
              leading: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white),
                ),
              ),
              title: Text(
                'RGB: ${color.r}, ${color.g}, ${color.b}',
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'monospace',
                ),
              ),
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
