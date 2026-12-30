import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/deck/presentation/bloc/deck_bloc.dart';
import 'package:quotability/features/deck/presentation/pages/deck_view.dart';

/// Route entry: creates the [DeckBloc] and shows [DeckView].
class DeckPage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<DeckBloc>()..add(const DeckEvent.started()),
    child: const DeckView(),
  );
}
