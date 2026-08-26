import 'package:flutter/material.dart';

import '1_variables.dart';
import '2_collections.dart';
import '3_operators.dart';
import '4_control_flow.dart';
import '5_functions.dart';
import '6_null_safety.dart';
import '7_advanced_control_flow.dart';
import '8_advanced_functions.dart';
import '9_advanced_null_safety.dart';

void main() {
  runApp(const DartAssignmentApp());
}

class DartAssignmentApp extends StatelessWidget {
  const DartAssignmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dart & Flutter Assignment',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const AssignmentHomeScreen(),
    );
  }
}

class AssignmentHomeScreen extends StatelessWidget {
  const AssignmentHomeScreen({super.key});

  void _runModule(BuildContext context, String name, VoidCallback callback) {
    callback();
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.white),
            const SizedBox(width: 8),
            Text('Executed: $name (Check Debug Console)'),
          ],
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dart Fundamentals Lab'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        children: [
          _buildHeader('Part A: Core Language Fundamentals'),
          _buildModuleTile(
            context,
            title: '1. Variables & Data Types',
            subtitle: 'Data types, dynamic vs Object, final vs const',
            icon: Icons.data_object,
            action: VariablesModule.run,
          ),
          _buildModuleTile(
            context,
            title: '2. Collections & Conversions',
            subtitle: 'Lists, Sets, Maps, and Type Parsing',
            icon: Icons.collections,
            action: CollectionsModule.run,
          ),
          _buildModuleTile(
            context,
            title: '3. Operators & Cascades',
            subtitle: 'Arithmetic, cascades, null-aware cascades',
            icon: Icons.calculate,
            action: OperatorsModule.run,
          ),
          _buildModuleTile(
            context,
            title: '4. Control Flow & Patterns',
            subtitle: 'If-else, tuple matching switch, loops & assert',
            icon: Icons.alt_route,
            action: ControlFlowModule.run,
          ),
          _buildModuleTile(
            context,
            title: '5. Functions & Closures',
            subtitle: 'Named args, higher-order functions, arrow syntax',
            icon: Icons.code,
            action: FunctionsModule.run,
          ),
          _buildModuleTile(
            context,
            title: '6. Null Safety Basics',
            subtitle: 'Nullable types, ??, ??=, ?., bang operator, type promotion',
            icon: Icons.shield,
            action: NullSafetyModule.run,
          ),
          const SizedBox(height: 12),
          _buildHeader('Part B: Advanced Dart 3 Features'),
          _buildModuleTile(
            context,
            title: '7. Advanced Control Flow',
            subtitle: 'Sealed classes, guard clauses, destructuring',
            icon: Icons.account_tree,
            action: AdvancedControlFlowModule.run,
            accentColor: Colors.deepOrange,
          ),
          _buildModuleTile(
            context,
            title: '8. Advanced Functions',
            subtitle: 'Generic transformers, parameter combos & state closures',
            icon: Icons.functions,
            action: AdvancedFunctionsModule.run,
            accentColor: Colors.deepOrange,
          ),
          _buildModuleTile(
            context,
            title: '9. Advanced Null Safety',
            subtitle: 'Late final lazy init, Never return, LateInitializationError',
            icon: Icons.verified_user,
            action: AdvancedNullSafetyModule.run,
            accentColor: Colors.deepOrange,
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildModuleTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback action,
    Color accentColor = Colors.deepPurple,
  }) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: accentColor.withValues(alpha: 0.15),
          child: Icon(icon, color: accentColor),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.play_circle_fill, size: 28),
        onTap: () => _runModule(context, title, action),
      ),
    );
  }
}