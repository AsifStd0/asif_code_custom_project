import 'package:asif_codes_custom/app/router/app_router.dart';
import 'package:asif_codes_custom/features/home/data/datasources/home_local_datasource.dart';
import 'package:asif_codes_custom/features/home/data/repositories/home_repository_impl.dart';
import 'package:asif_codes_custom/features/home/domain/usecases/get_home_message_usecase.dart';
import 'package:asif_codes_custom/presentation/screens/home/viewmodel/home_viewmodel.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    final dataSource = HomeLocalDataSource();
    final repository = HomeRepositoryImpl(dataSource);
    final useCase = GetHomeMessageUseCase(repository);
    _viewModel = HomeViewModel(useCase)..load();
    _viewModel.addListener(_rebuild);
  }

  @override
  void dispose() {
    _viewModel.removeListener(_rebuild);
    _viewModel.dispose();
    super.dispose();
  }

  void _rebuild() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MVVM Home')),
      body: Center(
        child: _viewModel.isLoading
            ? const CircularProgressIndicator()
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_viewModel.message),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppRouter.products);
                    },
                    child: const Text('Open dummy products'),
                  ),
                ],
              ),
      ),
    );
  }
}
