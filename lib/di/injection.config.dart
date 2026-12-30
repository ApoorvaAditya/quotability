// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:quotability/config/app_config.dart' as _i507;
import 'package:quotability/features/deck/application/get_deck.dart' as _i675;
import 'package:quotability/features/deck/application/mark_quote_seen.dart'
    as _i914;
import 'package:quotability/features/deck/data/datasources/deck_history_local_data_source.dart'
    as _i964;
import 'package:quotability/features/deck/data/datasources/deck_history_local_data_source_impl.dart'
    as _i338;
import 'package:quotability/features/deck/data/deck_data_module.dart' as _i8;
import 'package:quotability/features/deck/data/repositories/deck_history_repository_impl.dart'
    as _i461;
import 'package:quotability/features/deck/domain/repositories/i_deck_history_repository.dart'
    as _i136;
import 'package:quotability/features/deck/presentation/bloc/deck_bloc.dart'
    as _i324;
import 'package:quotability/features/offline_data/application/clear_offline_data.dart'
    as _i974;
import 'package:quotability/features/offline_data/presentation/bloc/offline_data_bloc.dart'
    as _i883;
import 'package:quotability/features/people/application/delete_person.dart'
    as _i983;
import 'package:quotability/features/people/application/get_people.dart'
    as _i535;
import 'package:quotability/features/people/application/merge_people.dart'
    as _i952;
import 'package:quotability/features/people/application/save_name_as_person.dart'
    as _i502;
import 'package:quotability/features/people/application/update_person.dart'
    as _i6;
import 'package:quotability/features/people/data/datasources/people_local_data_source.dart'
    as _i906;
import 'package:quotability/features/people/data/datasources/people_local_data_source_impl.dart'
    as _i388;
import 'package:quotability/features/people/data/people_data_module.dart'
    as _i562;
import 'package:quotability/features/people/data/repositories/people_repository_impl.dart'
    as _i286;
import 'package:quotability/features/people/domain/repositories/i_people_repository.dart'
    as _i395;
import 'package:quotability/features/people/presentation/bloc/people_bloc.dart'
    as _i859;
import 'package:quotability/features/quotes/application/add_quote.dart'
    as _i285;
import 'package:quotability/features/quotes/application/delete_quote.dart'
    as _i1070;
import 'package:quotability/features/quotes/application/get_known_tags.dart'
    as _i1045;
import 'package:quotability/features/quotes/application/get_quotes.dart'
    as _i199;
import 'package:quotability/features/quotes/application/get_recent_speakers.dart'
    as _i280;
import 'package:quotability/features/quotes/application/update_quote.dart'
    as _i485;
import 'package:quotability/features/quotes/data/datasources/quotes_local_data_source.dart'
    as _i463;
import 'package:quotability/features/quotes/data/datasources/quotes_local_data_source_impl.dart'
    as _i237;
import 'package:quotability/features/quotes/data/quotes_data_module.dart'
    as _i776;
import 'package:quotability/features/quotes/data/repositories/quotes_repository_impl.dart'
    as _i96;
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart'
    as _i830;
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart'
    as _i827;
import 'package:quotability/features/quotes/presentation/bloc/quote_page_bloc.dart'
    as _i1057;
import 'package:quotability/features/quotes/presentation/bloc/quotes_bloc.dart'
    as _i994;
import 'package:quotability/features/settings/application/get_settings.dart'
    as _i235;
import 'package:quotability/features/settings/application/update_locale_preference.dart'
    as _i623;
import 'package:quotability/features/settings/application/update_theme_preference.dart'
    as _i274;
import 'package:quotability/features/settings/data/datasources/settings_local_data_source.dart'
    as _i418;
import 'package:quotability/features/settings/data/datasources/settings_local_data_source_impl.dart'
    as _i359;
import 'package:quotability/features/settings/data/repositories/settings_repository_impl.dart'
    as _i767;
import 'package:quotability/features/settings/data/settings_data_module.dart'
    as _i368;
import 'package:quotability/features/settings/domain/repositories/i_settings_repository.dart'
    as _i806;
import 'package:quotability/features/settings/presentation/bloc/settings_bloc.dart'
    as _i421;
import 'package:quotability/infrastructure/app/app_info_module.dart' as _i24;
import 'package:quotability/infrastructure/app/flutter_app_lifecycle.dart'
    as _i536;
import 'package:quotability/infrastructure/logging/logging_module.dart'
    as _i969;
import 'package:quotability/infrastructure/network/connectivity_plus_service.dart'
    as _i634;
import 'package:quotability/infrastructure/network/network_module.dart'
    as _i152;
import 'package:quotability/infrastructure/network/no_token_refresher.dart'
    as _i611;
import 'package:quotability/infrastructure/network/secure_storage_access_token_provider.dart'
    as _i212;
import 'package:quotability/infrastructure/offline/offline_module.dart' as _i97;
import 'package:quotability/infrastructure/reporting/reporting_module.dart'
    as _i384;
import 'package:quotability/infrastructure/session/no_session_status.dart'
    as _i173;
import 'package:quotability/infrastructure/session/session_data_cleaner.dart'
    as _i444;
import 'package:quotability/infrastructure/session/session_module.dart'
    as _i724;
import 'package:quotability/infrastructure/storage/data_erasure_module.dart'
    as _i15;
import 'package:quotability/infrastructure/storage/flutter_secure_storage_impl.dart'
    as _i944;
import 'package:quotability/infrastructure/storage/hive_key_value_storage_factory.dart'
    as _i433;
import 'package:quotability/infrastructure/time/time_module.dart' as _i937;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appInfoModule = _$AppInfoModule();
    final offlineModule = _$OfflineModule();
    final sessionModule = _$SessionModule();
    final timeModule = _$TimeModule();
    final reportingModule = _$ReportingModule();
    final loggingModule = _$LoggingModule();
    final settingsDataModule = _$SettingsDataModule();
    final quotesDataModule = _$QuotesDataModule();
    final peopleDataModule = _$PeopleDataModule();
    final dataErasureModule = _$DataErasureModule();
    final deckDataModule = _$DeckDataModule();
    final networkModule = _$NetworkModule();
    await gh.singletonAsync<_i130.AppInfo>(
      () => appInfoModule.appInfo(),
      preResolve: true,
    );
    gh.lazySingleton<_i130.OfflinePolicy>(() => offlineModule.offlinePolicy());
    gh.lazySingleton<_i130.AuthRoutePolicy>(
      () => sessionModule.authRoutePolicy(),
    );
    gh.lazySingleton<_i130.Clock>(() => timeModule.clock());
    gh.lazySingleton<_i130.RandomSource>(() => timeModule.randomSource());
    gh.lazySingleton<_i130.AppLifecycle>(
      () => _i536.FlutterAppLifecycle.create(),
    );
    await gh.singletonAsync<_i130.CrashReporter>(
      () => reportingModule.crashReporter(
        gh<_i507.AppConfig>(),
        gh<_i130.AppInfo>(),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i130.ConnectivityService>(
      () => _i634.ConnectivityPlusService.create(),
    );
    gh.lazySingleton<_i130.IdGenerator>(
      () => timeModule.idGenerator(gh<_i130.RandomSource>()),
    );
    gh.lazySingleton<_i130.SessionExpiryListener>(
      () => const _i611.NoSessionExpiryListener(),
    );
    gh.lazySingleton<_i130.LogPolicy>(
      () => loggingModule.logPolicy(gh<_i507.AppConfig>()),
    );
    gh.lazySingleton<_i130.SecureStorage>(
      () => _i944.FlutterSecureStorageImpl.create(),
    );
    await gh.singletonAsync<_i130.KeyValueStorageFactory>(
      () => _i433.HiveKeyValueStorageFactory.create(),
      preResolve: true,
    );
    gh.lazySingleton<_i130.TokenRefresher>(
      () => const _i611.NoTokenRefresher(),
    );
    gh.lazySingleton<_i130.AppLogger>(
      () => loggingModule.appLogger(
        gh<_i130.CrashReporter>(),
        gh<_i130.LogPolicy>(),
        gh<_i130.Clock>(),
        gh<_i130.IdGenerator>(),
      ),
    );
    gh.lazySingleton<_i130.SessionStatus>(() => const _i173.NoSessionStatus());
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => settingsDataModule.settingsKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'settings',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => quotesDataModule.quotesKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'quotes',
      preResolve: true,
    );
    gh.lazySingleton<_i130.AccessTokenProvider>(
      () => _i212.SecureStorageAccessTokenProvider(gh<_i130.SecureStorage>()),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => peopleDataModule.peopleKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'people',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => offlineModule.offlineCacheStore(gh<_i130.KeyValueStorageFactory>()),
      instanceName: 'offline_cache',
      preResolve: true,
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.userDataEraserFor(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.AppLogger>(),
      ),
      instanceName: 'user_data_eraser',
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => deckDataModule.deckHistoryKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'deck_history',
      preResolve: true,
    );
    gh.lazySingleton<_i463.QuotesLocalDataSource>(
      () => _i237.QuotesLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'quotes'),
      ),
    );
    gh.lazySingleton<_i418.SettingsLocalDataSource>(
      () => _i359.SettingsLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'settings'),
      ),
    );
    gh.lazySingleton<_i130.OfflineCache>(
      () => offlineModule.offlineCache(
        gh<_i130.KeyValueStorage>(instanceName: 'offline_cache'),
      ),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.localDataEraser(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.SecureStorage>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i806.ISettingsRepository>(
      () => _i767.SettingsRepositoryImpl(
        gh<_i418.SettingsLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i235.GetSettings>(
      () => _i235.GetSettings(gh<_i806.ISettingsRepository>()),
    );
    gh.factory<_i623.UpdateLocalePreference>(
      () => _i623.UpdateLocalePreference(gh<_i806.ISettingsRepository>()),
    );
    gh.factory<_i274.UpdateThemePreference>(
      () => _i274.UpdateThemePreference(gh<_i806.ISettingsRepository>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i507.AppConfig>(),
        gh<_i130.AccessTokenProvider>(),
        gh<_i130.TokenRefresher>(),
        gh<_i130.SessionExpiryListener>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i906.PeopleLocalDataSource>(
      () => _i388.PeopleLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'people'),
      ),
    );
    gh.singleton<_i444.SessionDataCleaner>(
      () => _i444.SessionDataCleaner(
        gh<_i130.SessionStatus>(),
        gh<_i130.LocalDataEraser>(instanceName: 'user_data_eraser'),
        gh<_i130.AppLogger>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i830.IQuotesRepository>(
      () => _i96.QuotesRepositoryImpl(
        gh<_i463.QuotesLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i485.UpdateQuote>(
      () => _i485.UpdateQuote(gh<_i830.IQuotesRepository>(), gh<_i130.Clock>()),
    );
    gh.lazySingleton<_i964.DeckHistoryLocalDataSource>(
      () => _i338.DeckHistoryLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'deck_history'),
      ),
    );
    gh.factory<_i974.ClearOfflineData>(
      () => _i974.ClearOfflineData(gh<_i130.OfflineCache>()),
    );
    gh.factory<_i285.AddQuote>(
      () => _i285.AddQuote(
        gh<_i830.IQuotesRepository>(),
        gh<_i130.IdGenerator>(),
        gh<_i130.Clock>(),
      ),
    );
    gh.factory<_i1070.DeleteQuote>(
      () => _i1070.DeleteQuote(gh<_i830.IQuotesRepository>()),
    );
    gh.factory<_i1045.GetKnownTags>(
      () => _i1045.GetKnownTags(gh<_i830.IQuotesRepository>()),
    );
    gh.factory<_i199.GetQuotes>(
      () => _i199.GetQuotes(gh<_i830.IQuotesRepository>()),
    );
    gh.factory<_i280.GetRecentSpeakers>(
      () => _i280.GetRecentSpeakers(gh<_i830.IQuotesRepository>()),
    );
    gh.factory<_i883.OfflineDataBloc>(
      () => _i883.OfflineDataBloc(gh<_i974.ClearOfflineData>()),
    );
    gh.factory<_i421.SettingsBloc>(
      () => _i421.SettingsBloc(
        gh<_i235.GetSettings>(),
        gh<_i274.UpdateThemePreference>(),
        gh<_i623.UpdateLocalePreference>(),
      ),
    );
    gh.lazySingleton<_i395.IPeopleRepository>(
      () => _i286.PeopleRepositoryImpl(
        gh<_i906.PeopleLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i136.IDeckHistoryRepository>(
      () => _i461.DeckHistoryRepositoryImpl(
        gh<_i964.DeckHistoryLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i914.MarkQuoteSeen>(
      () => _i914.MarkQuoteSeen(
        gh<_i136.IDeckHistoryRepository>(),
        gh<_i130.Clock>(),
      ),
    );
    gh.factory<_i502.SaveNameAsPerson>(
      () => _i502.SaveNameAsPerson(
        gh<_i395.IPeopleRepository>(),
        gh<_i130.IdGenerator>(),
        gh<_i130.Clock>(),
      ),
    );
    gh.factory<_i952.MergePeople>(
      () => _i952.MergePeople(gh<_i395.IPeopleRepository>(), gh<_i130.Clock>()),
    );
    gh.factory<_i6.UpdatePerson>(
      () => _i6.UpdatePerson(gh<_i395.IPeopleRepository>(), gh<_i130.Clock>()),
    );
    gh.factory<_i675.GetDeck>(
      () => _i675.GetDeck(
        gh<_i830.IQuotesRepository>(),
        gh<_i136.IDeckHistoryRepository>(),
        gh<_i130.Clock>(),
        gh<_i130.RandomSource>(),
      ),
    );
    gh.factory<_i983.DeletePerson>(
      () => _i983.DeletePerson(gh<_i395.IPeopleRepository>()),
    );
    gh.factory<_i535.GetPeople>(
      () => _i535.GetPeople(gh<_i395.IPeopleRepository>()),
    );
    gh.factory<_i1057.QuotePageBloc>(
      () => _i1057.QuotePageBloc(
        gh<_i199.GetQuotes>(),
        gh<_i485.UpdateQuote>(),
        gh<_i1070.DeleteQuote>(),
        gh<_i535.GetPeople>(),
      ),
    );
    gh.factory<_i994.QuotesBloc>(
      () => _i994.QuotesBloc(
        gh<_i199.GetQuotes>(),
        gh<_i485.UpdateQuote>(),
        gh<_i1070.DeleteQuote>(),
        gh<_i535.GetPeople>(),
      ),
    );
    gh.factory<_i324.DeckBloc>(
      () => _i324.DeckBloc(
        gh<_i675.GetDeck>(),
        gh<_i914.MarkQuoteSeen>(),
        gh<_i485.UpdateQuote>(),
        gh<_i535.GetPeople>(),
      ),
    );
    gh.factory<_i859.PeopleBloc>(
      () => _i859.PeopleBloc(
        gh<_i535.GetPeople>(),
        gh<_i199.GetQuotes>(),
        gh<_i502.SaveNameAsPerson>(),
        gh<_i6.UpdatePerson>(),
        gh<_i952.MergePeople>(),
        gh<_i983.DeletePerson>(),
      ),
    );
    gh.factory<_i827.AddQuoteBloc>(
      () => _i827.AddQuoteBloc(
        gh<_i285.AddQuote>(),
        gh<_i485.UpdateQuote>(),
        gh<_i199.GetQuotes>(),
        gh<_i280.GetRecentSpeakers>(),
        gh<_i1045.GetKnownTags>(),
        gh<_i535.GetPeople>(),
      ),
    );
    return this;
  }
}

class _$AppInfoModule extends _i24.AppInfoModule {}

class _$OfflineModule extends _i97.OfflineModule {}

class _$SessionModule extends _i724.SessionModule {}

class _$TimeModule extends _i937.TimeModule {}

class _$ReportingModule extends _i384.ReportingModule {}

class _$LoggingModule extends _i969.LoggingModule {}

class _$SettingsDataModule extends _i368.SettingsDataModule {}

class _$QuotesDataModule extends _i776.QuotesDataModule {}

class _$PeopleDataModule extends _i562.PeopleDataModule {}

class _$DataErasureModule extends _i15.DataErasureModule {}

class _$DeckDataModule extends _i8.DeckDataModule {}

class _$NetworkModule extends _i152.NetworkModule {}
