import 'package:get_it/get_it.dart';

import '../features/goals/data/datasources/goals_local_data_source.dart';
import '../features/goals/data/repositories/goals_repository_impl.dart';
import '../features/goals/domain/repositories/goals_repository.dart';
import '../features/goals/domain/usecases/add_goal.dart';
import '../features/goals/domain/usecases/get_goals.dart';
import '../features/goals/presentation/cubit/goals_cubit.dart';
import '../features/home/data/datasources/home_local_data_source.dart';
import '../features/home/data/repositories/home_repository_impl.dart';
import '../features/home/domain/repositories/home_repository.dart';
import '../features/home/domain/usecases/get_home_overview.dart';
import '../features/home/presentation/cubit/home_cubit.dart';
import '../features/home/presentation/cubit/life_clock_cubit.dart';
import '../features/insights/data/datasources/insights_local_data_source.dart';
import '../features/insights/data/repositories/insights_repository_impl.dart';
import '../features/insights/domain/repositories/insights_repository.dart';
import '../features/insights/domain/usecases/get_insights_report.dart';
import '../features/insights/presentation/cubit/insights_cubit.dart';
import '../features/journal/data/datasources/journal_local_data_source.dart';
import '../features/journal/data/repositories/journal_repository_impl.dart';
import '../features/journal/domain/repositories/journal_repository.dart';
import '../features/journal/domain/usecases/add_journal_entry.dart';
import '../features/journal/domain/usecases/get_journal_overview.dart';
import '../features/journal/presentation/cubit/journal_cubit.dart';

final GetIt getIt = GetIt.instance;

/// Registers data sources, repositories, use cases and cubit factories.
void configureDependencies() {
  // Data sources.
  getIt
    ..registerLazySingleton(HomeLocalDataSource.new)
    ..registerLazySingleton(JournalLocalDataSource.new)
    ..registerLazySingleton(InsightsLocalDataSource.new)
    ..registerLazySingleton(GoalsLocalDataSource.new);

  // Repositories.
  getIt
    ..registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(getIt<HomeLocalDataSource>()),
    )
    ..registerLazySingleton<JournalRepository>(
      () => JournalRepositoryImpl(getIt<JournalLocalDataSource>()),
    )
    ..registerLazySingleton<InsightsRepository>(
      () => InsightsRepositoryImpl(getIt<InsightsLocalDataSource>()),
    )
    ..registerLazySingleton<GoalsRepository>(
      () => GoalsRepositoryImpl(getIt<GoalsLocalDataSource>()),
    );

  // Use cases.
  getIt
    ..registerLazySingleton(() => GetHomeOverview(getIt<HomeRepository>()))
    ..registerLazySingleton(
      () => GetJournalOverview(getIt<JournalRepository>()),
    )
    ..registerLazySingleton(() => AddJournalEntry(getIt<JournalRepository>()))
    ..registerLazySingleton(
      () => GetInsightsReport(getIt<InsightsRepository>()),
    )
    ..registerLazySingleton(() => GetGoals(getIt<GoalsRepository>()))
    ..registerLazySingleton(() => AddGoal(getIt<GoalsRepository>()));

  // Cubits.
  getIt
    ..registerFactory(() => HomeCubit(getIt<GetHomeOverview>()))
    ..registerFactory(LifeClockCubit.new)
    ..registerFactory(
      () => JournalCubit(
        getJournalOverview: getIt<GetJournalOverview>(),
        addJournalEntry: getIt<AddJournalEntry>(),
      ),
    )
    ..registerFactory(() => InsightsCubit(getIt<GetInsightsReport>()))
    ..registerFactory(
      () => GoalsCubit(getGoals: getIt<GetGoals>(), addGoal: getIt<AddGoal>()),
    );
}
