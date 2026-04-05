import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math';

import 'package:flutter_riverpod/legacy.dart';

const Map<String, String> animalsList = {
  'Cat':
      'https://i.pinimg.com/736x/69/d4/f5/69d4f553a801270cc080e78402855353.jpg',
  'Dog':
      'https://i.pinimg.com/control1/736x/9e/bf/a9/9ebfa99ee766bd67f6d3101778748504.jpg',
  'Mouse':
      'https://i.pinimg.com/736x/69/57/ef/6957ef15aa788e1adaa9b2097adc2115.jpg',
};

final currentAnimalProvider = StateProvider<String>((ref) {
  final animalKeys = animalsList.keys.toList();
  return animalKeys[Random().nextInt(animalKeys.length)];
});

void shuffle(WidgetRef ref) {
  final keys = animalsList.keys.toList();
  ref.read(currentAnimalProvider.notifier).state =
      keys[Random().nextInt(keys.length)];
}

void checkAnswer(BuildContext context, WidgetRef ref, String selectedName) {
  final correctAnswer = ref.read(currentAnimalProvider);
  final isRight = selectedName == correctAnswer;

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(isRight ? 'Right' : 'Wrong'),
      content: Text(
        isRight ? 'Это действительно $correctAnswer!' : 'Попробуй еще раз',
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            if (isRight) shuffle(ref);
          },
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

class RiverpodPractise extends ConsumerWidget {
  const RiverpodPractise({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentKey = ref.watch(currentAnimalProvider);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text('Guess an animal'),),
        body: Center(
          child: Column(
            children: [
              ClipRRect(
                clipBehavior: Clip.hardEdge,
                borderRadius: BorderRadius.circular(20),
                child: CachedNetworkImage(
                  fit: BoxFit.contain,
                  imageUrl: animalsList[currentKey]!,
                  height: 300,
                  placeholder: (context, url) =>
                      Center(child: const CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.error, size: 50),
                ),
              ),
              const SizedBox(height: 50),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        checkAnswer(context, ref, 'Cat');
                      },
                      child: Text('Cat'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        checkAnswer(context, ref, 'Dog');
                      },
                      child: Text('Dog'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        checkAnswer(context, ref, 'Mouse');
                      },
                      child: Text('Mouse'),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.only(top: 40),
                child: Divider(),
              ),
              ElevatedButton.icon(
                onPressed: () => shuffle(ref),
                icon: const Icon(Icons.refresh),
                label: const Text('Shuffle Image'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amberAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
