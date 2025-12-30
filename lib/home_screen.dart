import 'package:ecommerceapp/view_models/appbar.dart';
import 'package:ecommerceapp/view_models/featuring.dart';
import 'package:ecommerceapp/view_models/search_bar.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 247, 245, 245),
      appBar: AppBar(title: const Text('Home Screen'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: 
        SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              AppBarMenu(),
              SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    SearchBarMenu(),
                    SizedBox(height: 16),
                    Featuring(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

