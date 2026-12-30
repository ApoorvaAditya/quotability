import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Some;
import 'package:material_ui/material_ui.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_view.dart';

/// Route entry: creates the [AddQuoteBloc] for the saved quote whose id is
/// [id], and shows it in the capture form ([AddQuoteView]) to change it.
class EditQuotePage extends StatelessWidget {
  /// Creates the page for the quote with [id] (from the address, so it may
  /// not be a valid id).
  const new({required this.id, super.key});

  /// The id from the address.
  final String id;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        getIt<AddQuoteBloc>()..add(AddQuoteEvent.started(editing: Some(id))),
    child: AddQuoteView(today: CalendarDate.of(getIt<Clock>().now())),
  );
}
