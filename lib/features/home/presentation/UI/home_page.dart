import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practice_riverpod/features/home/presentation/logic/counter_provider.dart';
import 'package:practice_riverpod/features/home/presentation/logic/quote_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Consumer(
                  builder: (context, ref, child) {
                    int counter = ref.watch(counterProvider);
                    return Text(
                      counter.toString(),
                      style: TextStyle(fontSize: 30),
                    );
                  },
                ),
                SizedBox(height: 100, width: double.infinity),
                Consumer(
                  builder: (context, ref, child) {
                    final quoteResult = ref.watch(quoteProvider);
                    print("final " + quoteResult.toString());
                    return quoteResult.when(
                      data: (data) => Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          data?.content ?? '',
                          style: TextStyle(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      error: (error, stackTrace) => Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          error.toString(),
                          style: TextStyle(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      loading: () => Center(child: CircularProgressIndicator()),
                    );
                  },
                ),
              ],
            ),

            Consumer(
              builder: (context, ref, child) {
                return Positioned(
                  right: 10,
                  bottom: 10,
                  child: FloatingActionButton(
                    onPressed: () {
                      ref.read(quoteProvider.notifier).getRandomQuote();
                    },
                    backgroundColor: Colors.black,

                    child: Icon(Icons.arrow_forward, color: Colors.white54),
                  ),
                );
              },
            ),

            Positioned(
              left: 10,
              bottom: 10,
              child: Consumer(
                builder: (context, ref, child) {
                  return FloatingActionButton(
                    onPressed: () {
                      ref.read(counterProvider.notifier).increase();
                    },
                    backgroundColor: Colors.black,

                    child: Icon(Icons.add, color: Colors.white54),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
