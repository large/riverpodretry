import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final testProvider = FutureProvider.family<List<String>, bool>((ref, forceReload) async {
  final random = Random();
  int itemCount = random.nextInt(100);

  await Future.delayed(Duration(seconds: 2));

  if(itemCount >= 5) {
    throw Exception("We are throwing an error");
  }

  return List.generate(itemCount, (index) => "item $index");
});