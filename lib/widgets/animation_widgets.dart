import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyStateLottie extends StatelessWidget {
  final String message;
  final double size;

  const EmptyStateLottie({
    super.key,
    this.message = 'No Todos Yet',
    this.size = 200,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: Lottie.asset(
              'assets/animations/empty_box.json',
              width: size,
              height: size,
              repeat: true,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.inbox, size: size * 0.5, color: Colors.grey);
              },
            ),
          ),
          const SizedBox(height: 20),
          Text(
            message,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class LoadingLottie extends StatelessWidget {
  final double size;
  final String? message;

  const LoadingLottie({super.key, this.size = 100, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: Lottie.asset(
              'assets/animations/loading.json',
              width: size,
              height: size,
              errorBuilder: (context, error, stackTrace) {
                return SizedBox(
                  width: size,
                  height: size,
                  child: const CircularProgressIndicator(),
                );
              },
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(message!, style: const TextStyle(fontSize: 16)),
          ],
        ],
      ),
    );
  }
}

class CompleteLottie extends StatelessWidget {
  final Duration duration;

  const CompleteLottie({
    super.key,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 200,
        height: 200,
        child: Lottie.asset(
          'assets/animations/complete.json',
          width: 200,
          height: 200,
          repeat: false,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 100,
            );
          },
        ),
      ),
    );
  }
}

class AnimatedCheckmark extends StatefulWidget {
  final bool isChecked;
  final Duration duration;
  final VoidCallback onComplete;

  const AnimatedCheckmark({
    super.key,
    required this.isChecked,
    this.duration = const Duration(milliseconds: 500),
    required this.onComplete,
  });

  @override
  State<AnimatedCheckmark> createState() => _AnimatedCheckmarkState();
}

class _AnimatedCheckmarkState extends State<AnimatedCheckmark>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    if (widget.isChecked) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(AnimatedCheckmark oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isChecked != oldWidget.isChecked) {
      if (widget.isChecked) {
        _controller.forward().then((_) => widget.onComplete());
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(
        begin: 1.0,
        end: 1.1,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut)),
      child: Icon(
        widget.isChecked ? Icons.check_circle : Icons.circle_outlined,
        color: widget.isChecked ? Colors.green : Colors.grey,
      ),
    );
  }
}

class SlideInAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Offset offset;

  const SlideInAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.offset = const Offset(0, 50),
  });

  @override
  State<SlideInAnimation> createState() => _SlideInAnimationState();
}

class _SlideInAnimationState extends State<SlideInAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _offsetAnimation = Tween<Offset>(
      begin: widget.offset,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(position: _offsetAnimation, child: widget.child);
  }
}
