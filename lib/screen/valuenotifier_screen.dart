import 'package:flutter/material.dart';

class ValuenotifierScreen extends StatelessWidget {
  ValuenotifierScreen({super.key});

  ValueNotifier<int> _counter = ValueNotifier<int>(0);
  ValueNotifier<bool> isvisible = ValueNotifier<bool>(false);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text('ValueListner Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ValueListenableBuilder(
              valueListenable: isvisible,
              builder: (context, value, child) {
                return TextFormField(
                  obscureText: isvisible.value,
                  decoration: InputDecoration(
                    suffixIcon: isvisible.value
                        ? IconButton(
                            onPressed: () {
                              isvisible.value = false;
                            },
                            icon: Icon(Icons.visibility),
                          )
                        : IconButton(
                            onPressed: () {
                              isvisible.value = true;
                            },
                            icon: Icon(Icons.visibility_off),
                          ),
                    hintText: 'Enter something',
                  ),
                );
              },
            ),

            ValueListenableBuilder(
              valueListenable: _counter,
              builder: (context, value, child) {
                return Column(
                  children: [
                    Text(
                      _counter.value.toString(),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _counter.value++;
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
