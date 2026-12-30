import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/people/presentation/bloc/people_bloc.dart';
import 'package:quotability/features/people/presentation/pages/person_view.dart';

/// Route entry: creates the [PeopleBloc] and shows the [PersonView] of [id].
class PersonPage extends StatelessWidget {
  /// Creates the page for the person whose id is [id] (from the address, so
  /// it may not be a valid id).
  const new({required this.id, super.key});

  /// The id from the address.
  final String id;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<PeopleBloc>()..add(const PeopleEvent.started()),
    child: PersonView(id: UniqueId.create(id).toOption()),
  );
}
