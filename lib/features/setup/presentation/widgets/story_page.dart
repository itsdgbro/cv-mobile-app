import 'package:flutter/material.dart';

class StoryPage extends StatelessWidget {
  const StoryPage({
    super.key,
    required this.scene,
    required this.current,
    required this.total,
    required this.showTapHint,
    required this.onNext,
    required this.onSkip,
  });

  final StoryScene scene;
  final int current;
  final int total;
  final bool showTapHint;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final landscape = size.width > size.height;
    final characterHeight = landscape ? size.height * .43 : size.height * .35;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onNext,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            scene.backgroundAsset ?? 'assets/images/background.png',
            fit: BoxFit.cover,
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            switchInCurve: Curves.easeOutCubic,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(.05, .03),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: Stack(
              key: ValueKey(current),
              fit: StackFit.expand,
              children: [
                Positioned(
                  left: landscape ? 20 : 18,
                  bottom: landscape ? 18 : 38,
                  child: Image.asset(
                    scene.characterAsset,
                    height: characterHeight,
                  ),
                ),
                Positioned(
                  left: landscape ? 105 : 108,
                  right: landscape ? null : 12,
                  bottom: landscape ? 52 : size.height * .27,
                  child: SizedBox(
                    width: landscape ? 230 : 270,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset('assets/images/cloud.png', width: 270),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Text(
                            scene.message,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: landscape ? 11 : 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _StoryProgress(current: current, total: total),
                  const Spacer(),
                  AnimatedOpacity(
                    opacity: showTapHint ? 1 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Text(
                        'Tap to proceed',
                        style: TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton.icon(
                      onPressed: onSkip,
                      icon: const Text('▷'),
                      label: const Text('Skip story'),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.black54,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryProgress extends StatelessWidget {
  const _StoryProgress({required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        total,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: current == index ? 24 : 7,
          height: 7,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: index <= current ? Colors.white : Colors.white54,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}

class StoryScene {
  const StoryScene({
    required this.characterAsset,
    required this.message,
    this.backgroundAsset,
  });

  final String characterAsset;
  final String message;
  final String? backgroundAsset;
}
