import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';
import '../features/goals/presentation/cubit/goals_cubit.dart';
import '../features/home/presentation/cubit/home_cubit.dart';
import '../features/home/presentation/cubit/life_clock_cubit.dart';
import '../features/insights/presentation/cubit/insights_cubit.dart';
import '../features/journal/presentation/cubit/journal_cubit.dart';
import 'app_router.dart';
import 'dependency_injection.dart';

/// Root widget: provides the feature cubits above the router so tab state
/// survives navigation, then builds the themed [MaterialApp].
class AstroApp extends StatefulWidget {
  const AstroApp({super.key});

  @override
  State<AstroApp> createState() => _AstroAppState();
}

class _AstroAppState extends State<AstroApp> {
  late final GoRouter _router = createAppRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<HomeCubit>()..load()),
        BlocProvider(create: (_) => getIt<LifeClockCubit>()),
        BlocProvider(create: (_) => getIt<GoalsCubit>()..load()),
        BlocProvider(create: (_) => getIt<JournalCubit>()..load()),
        BlocProvider(create: (_) => getIt<InsightsCubit>()..load()),
      ],
      child: MaterialApp.router(
        title: 'Astro Journal',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        routerConfig: _router,
      ),
    );
  }
}
