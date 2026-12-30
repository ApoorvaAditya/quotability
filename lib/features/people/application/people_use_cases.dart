/// Every people use case, each in its own file. Kept so imports written
/// before the split still compile; new code imports the use case's file.
library;

export 'package:quotability/features/people/application/delete_person.dart';
export 'package:quotability/features/people/application/get_people.dart';
export 'package:quotability/features/people/application/merge_people.dart';
export 'package:quotability/features/people/application/save_name_as_person.dart';
export 'package:quotability/features/people/application/update_person.dart';
