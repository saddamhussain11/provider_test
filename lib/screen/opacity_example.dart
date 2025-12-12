import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_test/provider/opacity_provider.dart';

class OpacityExample extends StatefulWidget {
  const OpacityExample({super.key});

  @override
  State<OpacityExample> createState() => _OpacityExampleState();
}

class _OpacityExampleState extends State<OpacityExample> {
  @override
  Widget build(BuildContext context) {
    print('rebuild');
    final opactyprovider = Provider.of<OpacityProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text('opacity Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Consumer<OpacityProvider>(
              builder: (context, value, child) {
                return Slider(
                  value: value.opacty,
                  onChanged: (valu) {
                    value.changeopacity(valu);

                    print(opactyprovider.opacty);
                  },
                );
              },
            ),
            Consumer<OpacityProvider>(
              builder: (context, value, child) {
                return Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 100,
                        color: Colors.red.withOpacity(value.opacty),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 100,
                        color: Colors.green.withOpacity(value.opacty),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
