import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/app/app.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/deck/presentation/bloc/deck_bloc.dart';
import 'package:quotability/features/settings/domain/entities/app_settings.dart';
import 'package:quotability/features/settings/domain/value_objects/theme_preference.dart';
import 'package:quotability/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:quotability/infrastructure/session/no_session_status.dart';

import '../features/settings/helpers.dart';

class _MockDeckBloc extends MockBloc<DeckEvent, DeckState> implements DeckBloc;

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

final class _Session implements SessionStatus {
  final controller = StreamController<SessionState>.broadcast();

  @override
  SessionState state = SessionState.signedIn(
    SessionUserId.create('a').getOrElse((f) => fail('$f')),
  );

  @override
  Stream<SessionState> get changes => controller.stream;

  void emit(SessionState next) {
    state = next;
    controller.add(next);
  }
}

void main() {
  late _MockSettingsBloc settingsBloc;
  late _Session session;

  setUp(() {
    session = _Session();
    addTearDown(session.controller.close);
    final deckBloc = _MockDeckBloc();
    when(() => deckBloc.state).thenReturn(const DeckState.loading());
    settingsBloc = _MockSettingsBloc();
    getIt
      ..registerFactory<DeckBloc>(() => deckBloc)
      ..registerFactory<SettingsBloc>(() => settingsBloc)
      ..registerSingleton<SessionStatus>(const NoSessionStatus())
      ..registerSingleton<AuthRoutePolicy>(AuthRoutePolicy.open);
  });

  tearDown(getIt.reset);

  testWidgets('renders nothing until settings are loaded', (tester) async {
    when(() => settingsBloc.state).thenReturn(const SettingsState.initial());
    await tester.pumpWidget(const App());
    expect(find.byType(MaterialApp), findsNothing);
    verify(() => settingsBloc.add(const SettingsEvent.started())).called(1);
  });

  testWidgets('screens and blocs start fresh when the signed-in user changes', (
    tester,
  ) async {
    var created = 0;
    await getIt.unregister<DeckBloc>();
    await getIt.unregister<SessionStatus>();
    getIt
      ..registerFactory<DeckBloc>(() {
        created++;
        final bloc = _MockDeckBloc();
        when(() => bloc.state).thenReturn(const DeckState.loading());
        return bloc;
      })
      ..registerSingleton<SessionStatus>(session);
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
    await tester.pumpWidget(const App());
    await tester.pump();
    final before = created;

    session.emit(const SessionState.signedOut());
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();

    expect(created, greaterThan(before));
  });

  testWidgets('applies the saved theme and language', (tester) async {
    when(() => settingsBloc.state).thenReturn(
      SettingsState.ready(
        AppSettings(theme: ThemePreference.dark, locale: languageOf('es')),
      ),
    );
    await tester.pumpWidget(const App());
    await tester.pump();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    expect(app.locale, const Locale('es'));
    expect(find.text('Añadir cita'), findsOneWidget);
  });
}
