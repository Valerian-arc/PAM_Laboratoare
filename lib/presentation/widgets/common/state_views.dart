import 'dart:async';

import 'package:flutter/material.dart';

/// Shown while a page's data is loading.
///
/// If loading takes longer than [slowAfter] (the API server may be waking
/// up), [slowMessage] is shown under the spinner.
class LoadingView extends StatefulWidget {
  final Color color;
  final String message;
  final String slowMessage;
  final Duration slowAfter;

  const LoadingView({
    super.key,
    required this.color,
    this.message = 'Loading…',
    this.slowMessage = 'The server is waking up, this can take up to a minute…',
    this.slowAfter = const Duration(seconds: 6),
  });

  @override
  State<LoadingView> createState() => _LoadingViewState();
}

class _LoadingViewState extends State<LoadingView> {
  Timer? _timer;
  bool _isSlow = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.slowAfter, () {
      if (mounted) setState(() => _isSlow = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(color: Color(0xFF858597), fontSize: 14);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 34,
              height: 34,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: widget.color,
              ),
            ),
            const SizedBox(height: 14),
            Text(widget.message, style: style),
            if (_isSlow) ...[
              const SizedBox(height: 6),
              Text(
                widget.slowMessage,
                textAlign: TextAlign.center,
                style: style.copyWith(fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Shown when loading failed, with a retry button.
class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final Color color;

  const ErrorView({
    super.key,
    required this.message,
    required this.onRetry,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, size: 48, color: color),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF858597), fontSize: 14),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: color),
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
