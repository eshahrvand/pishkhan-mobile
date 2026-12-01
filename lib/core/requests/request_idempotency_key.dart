import 'dart:math';

/// A new logical request gets a key; callers retain it for transport retries.
String createRequestIdempotencyKey() => List.generate(
  16,
  (_) => Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
).join();
