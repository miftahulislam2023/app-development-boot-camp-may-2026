import 'package:flutter/material.dart';

class StatePage extends StatelessWidget {
    const StatePage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            backgroundColor: Colors.white,

            body: Center(
                child: Text(
                    "State Page",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
            )
        );
    }
}
