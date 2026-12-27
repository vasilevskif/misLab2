import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/api_service.dart';
import 'screens/categories_screen.dart';
import 'state/app_state.dart';
import 'l10n/strings.dart';


void main() {
runApp(MealDBApp());
}


class MealDBApp extends StatelessWidget {
@override
Widget build(BuildContext context) {
return MultiProvider(
providers: [
Provider<ApiService>(create: (_) => ApiService()),
ChangeNotifierProvider<AppState>(create: (_) => AppState()),
],
child: Consumer<AppState>(builder: (context, appState, _) {
return MaterialApp(
title: 'MealDB Recipes',
theme: ThemeData(
primarySwatch: Colors.deepOrange,
visualDensity: VisualDensity.adaptivePlatformDensity,
),
home: CategoriesScreen(),
localizationsDelegates: [],
);
}),
);
}
}