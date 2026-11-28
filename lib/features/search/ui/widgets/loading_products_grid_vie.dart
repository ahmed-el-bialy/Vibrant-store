import 'package:flutter/material.dart';
import 'package:flux_store/core/widgets/loading_card.dart';

class LoadingProductsGridView extends StatelessWidget {
  const LoadingProductsGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: .6,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return const LoadingCard();
      },
    );
  }
}
