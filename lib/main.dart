import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'repositories/portfolio_repository.dart';
import 'repositories/static_repository.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // REPOSITORY CONFIGURATION
  final repository = StaticPortfolioRepository();

  runApp(PortfolioApp(repository: repository));
}

class PortfolioApp extends StatelessWidget {
  final PortfolioRepository repository;

  const PortfolioApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'John Olorunsogo | Cloud-Native Software Engineer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: HomePage(repository: repository),
    );
  }
}
