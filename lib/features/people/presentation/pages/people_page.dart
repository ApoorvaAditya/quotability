import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/people/presentation/bloc/people_bloc.dart';
import 'package:quotability/features/people/presentation/pages/people_view.dart';

/// Route entry: creates the [PeopleBloc] and shows [PeopleView].
class PeoplePage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<PeopleBloc>()..add(const PeopleEvent.started()),
    child: const PeopleView(),
  );
}
