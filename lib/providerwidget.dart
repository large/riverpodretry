import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpodretry/provider.dart';

class Providerwidget extends ConsumerStatefulWidget {
  const Providerwidget({super.key});

  @override
  ConsumerState<Providerwidget> createState() => _ProviderwidgetState();
}

class _ProviderwidgetState extends ConsumerState<Providerwidget> {
  @override
  Widget build(BuildContext context) {
    final providerData = ref.watch(testProvider(false));
    return providerData.when(
      data: (data) {
        return Column(
          children: List.generate(data.length, (index) {
            return Text(data[index]);
          }),
        );
      },
      error: (error, stackTrace) {
        return Text("Error");
      },
      loading: () {
        return const CircularProgressIndicator();
      },
    );
  }
}
