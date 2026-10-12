import 'package:flutter/material.dart';
import 'package:flutter_application_1/model.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Model(),
      child: Consumer<Model>(
        builder: (context, value, child) {
          return Scaffold(
            body:  Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Column(
                  children: [
                    Text(value.name),
                    MaterialButton(
                      color: Colors.blue,
                      textColor: Colors.white,
                      onPressed: () {
                        value.changeName();
                      },
                      child: Text('Do Something'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
