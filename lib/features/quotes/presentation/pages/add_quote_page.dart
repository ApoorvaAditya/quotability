import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_view.dart';

/// Route entry: creates the [AddQuoteBloc] and shows [AddQuoteView], with
/// today as the day the quote was said.
class AddQuotePage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<AddQuoteBloc>()..add(const AddQuoteEvent.started()),
    child: AddQuoteView(today: CalendarDate.of(getIt<Clock>().now())),
  );
}
