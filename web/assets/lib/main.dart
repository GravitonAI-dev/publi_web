import 'package:flutter/material.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:web_conf_gpt/app_theme.dart';
import 'package:web_conf_gpt/presentation/routes/router.dart';
import 'package:web_conf_gpt/provider/section_contact_viewmodel.dart';
import 'package:web_conf_gpt/value/values.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Layout(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SectionContactViewModel()),
        ],
        child: MaterialApp(
          title: StringConst.APP_NAME,
          theme: AppTheme.lightThemeData,
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.homePage,
          onGenerateRoute: AppRoutes.generateRoute,
        ),
      ),
    );
  }
}
