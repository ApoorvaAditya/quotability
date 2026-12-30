import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/quotes/presentation/bloc/quotes_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/quotes_view.dart';

/// Route entry: creates the [QuotesBloc] and shows [QuotesView].
class QuotesPage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<QuotesBloc>()..add(const QuotesEvent.started()),
    child: const QuotesView(),
  );
}
