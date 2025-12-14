import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_test/provider/favorite_provider.dart';
import 'package:provider_test/screen/favorite_screen.dart';

class FavoriteExample extends StatefulWidget {
  const FavoriteExample({super.key});

  @override
  State<FavoriteExample> createState() => _FavoriteExampleState();
}

class _FavoriteExampleState extends State<FavoriteExample> {
  @override
  Widget build(BuildContext context) {
    // final favoriteprovider = Provider.of<FavoriteProvider>(
    //   context,
    //   listen: false,
    // );
    print('rebuild');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FavoriteScreen()),
              );
            },
            icon: Icon(Icons.favorite),
          ),
        ],
        title: Text('Favorite Example'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Consumer<FavoriteProvider>(
                    builder: (context, value, child) {
                      return ListTile(
                        onTap: () {
                          if (value.selecteditemlist.contains(index)) {
                            value.removeitem(index);
                          } else {
                            value.additem(index);
                          }
                        },
                        title: Text('item :' + index.toString()),
                        trailing: value.selecteditemlist.contains(index)
                            ? Icon(Icons.favorite)
                            : Icon(Icons.favorite_outline),
                      );
                    },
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
