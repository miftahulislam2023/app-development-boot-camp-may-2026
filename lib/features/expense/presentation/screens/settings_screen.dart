import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mexpense/core/theme/theme_bloc/theme_bloc.dart';
import 'package:mexpense/core/theme/theme_bloc/theme_event.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Settings", style: Theme.of(context).textTheme.headlineLarge),

            const SizedBox(height: 20),
            SwitchListTile(
              title: const Text("Dark mode"),
              value: context.watch<ThemeBloc>().state.isDark,
              onChanged: (value) {
                context.read<ThemeBloc>().add(ToggleThemeEvent());
              },
            ),
          ],
        ),
      ),
    );
  }
}
