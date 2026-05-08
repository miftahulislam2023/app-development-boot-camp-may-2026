import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:mexpense/core/navigation/main_screen.dart';
import 'package:mexpense/core/theme/app_theme.dart';
import 'package:mexpense/core/theme/theme_bloc/theme_bloc.dart';
import 'package:mexpense/core/theme/theme_bloc/theme_state.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_bloc.dart';
import 'package:mexpense/features/expense/presentation/bloc/expense_event.dart';

void main() async {
  //Hive initialized koro
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  //Database kholo
  await Hive.openBox("expenseBox");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ExpenseBloc()..add(LoadExpensesEvent()),
        ),
        BlocProvider(create: (_) => ThemeBloc()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            title: 'MExpense',
            debugShowCheckedModeBanner: false,
            theme: state.isDark ? AppTheme.darkTheme : AppTheme.lightTheme,
            home: const MainScreen(),
          );
        },
      ),
    );
  }
}
