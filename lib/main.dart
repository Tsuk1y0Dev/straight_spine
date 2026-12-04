import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'main_navigator.dart';

Future<void> main() async {
	WidgetsFlutterBinding.ensureInitialized();
	await RiveNative.init();
	runApp(MainApp());
}


class MainApp extends StatelessWidget {
	const MainApp({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			home: AppNavigator()
		);
	}
}
