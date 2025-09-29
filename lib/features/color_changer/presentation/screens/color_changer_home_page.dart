import 'package:flutter/material.dart';
import 'package:random_color_changer_test_task/core/utils/color_utils.dart';
import 'package:random_color_changer_test_task/features/color_changer/presentation/widgets/color_history_dialog.dart';

/// The main screen that shows the background color and tap counter.
class ColorChangerHomePage extends StatefulWidget {
  /// Creates the [ColorChangerHomePage].
  const ColorChangerHomePage({super.key});

  @override
  State<ColorChangerHomePage> createState() => _ColorChangerHomePageState();
}

class _ColorChangerHomePageState extends State<ColorChangerHomePage>
    with TickerProviderStateMixin {
  Color _backgroundColor = Colors.white;
  int _tapCount = 0;
  final List<Color> _colorHistory = [];
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _changeBackgroundColor() {
    setState(() {
      _tapCount++;
      _colorHistory.add(_backgroundColor);
      if (_colorHistory.length > 10) {
        _colorHistory.removeAt(0);
      }
      _backgroundColor = generateRandomColor();
    });

    _animationController.forward().then((_) => _animationController.reverse());
  }

  void _resetApp() {
    setState(() {
      _backgroundColor = Colors.white;
      _tapCount = 0;
      _colorHistory.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color textColor = getContrastingTextColor(_backgroundColor);

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: GestureDetector(
        onTap: _changeBackgroundColor,
        child: AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: _backgroundColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Hello there',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        shadows: [
                          Shadow(
                            offset: const Offset(2, 2),
                            blurRadius: 4,
                            color: Colors.black.withValues(alpha: 0.3),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Taps: $_tapCount',
                      style: TextStyle(
                        fontSize: 18,
                        color: textColor.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: textColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: textColor.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        'RGB: '
                        '${(_backgroundColor.r * 255.0).round() & 0xff}, '
                        '${(_backgroundColor.g * 255.0).round() & 0xff}, '
                        '${(_backgroundColor.b * 255.0).round() & 0xff}',
                        style: TextStyle(
                          fontSize: 14,
                          color: textColor.withValues(alpha: 0.9),
                          fontFamily: 'monospace',
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      'Tap anywhere to change color!',
                      style: TextStyle(
                        fontSize: 16,
                        color: textColor.withValues(alpha: 0.7),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _resetApp,
            tooltip: 'Reset App',
            backgroundColor: textColor.withValues(alpha: 0.2),
            child: Icon(Icons.refresh, color: textColor),
          ),
          const SizedBox(height: 10),
          if (_colorHistory.isNotEmpty)
            FloatingActionButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => ColorHistoryDialog(
                    colorHistory: _colorHistory,
                    textColor: textColor,
                  ),
                );
              },
              tooltip: 'Color History',
              backgroundColor: textColor.withValues(alpha: 0.2),
              child: Icon(Icons.palette, color: textColor),
            ),
        ],
      ),
    );
  }
}
