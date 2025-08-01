import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:solid_fam_run/pages/_layout/app_bar.dart';
import 'package:solid_fam_run/pages/_layout/menu_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: layoutAppBar(title: 'Simple Fam Run'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome.",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                MenuCard(
                  title: "Scan",
                  icon: Icon(Icons.receipt_long),
                  press: () {
                    context.go('/scan');
                  },
                ),
                Divider(),
                MenuCard(
                  title: "Settings",
                  icon: Icon(Icons.settings),
                  press: () {},
                ),
                Divider(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}