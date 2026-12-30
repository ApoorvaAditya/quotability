import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/quotes/presentation/bloc/quote_page_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/quote_page_view.dart';

/// Route entry: creates the [QuotePageBloc] and shows the [QuotePageView] of
/// [id].
class QuotePage extends StatelessWidget {
  /// Creates the page for the quote whose id is [id] (from the address, so
  /// it may not be a valid id).
  const new({required this.id, super.key});

  /// The id from the address.
  final String id;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<QuotePageBloc>()..add(const QuotePageEvent.started()),
    child: QuotePageView(id: UniqueId.create(id).toOption()),
  );
}
