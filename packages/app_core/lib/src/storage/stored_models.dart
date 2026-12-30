import 'package:app_core/src/json/json_decode.dart';
import 'package:app_core/src/storage/key_value_storage.dart';
import 'package:app_core/src/storage/storage_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// What a store that holds one JSON entry per record gives back: the
/// `models` that could be decoded, and how many entries could not be
/// understood (they are kept on disk, but not shown).
typedef StoredModels<M> = ({List<M> models, int unreadable});

/// Reading a store that holds one JSON entry per record.
extension JsonModelEntries on KeyValueStorage {
  /// Every entry, decoded with [fromJson] (typically a json_serializable
  /// `fromJson`). An entry that is not a JSON object of that shape is
  /// counted as unreadable instead of failing the whole read.
  @useResult
  Future<Either<StorageFailure, StoredModels<M>>> readJsonModels<M>(
    M Function(Map<String, dynamic> json) fromJson,
  ) async => (await readAll()).map((entries) {
    final decoded = [
      for (final raw in entries.values) decodeJsonModel(raw, fromJson),
    ];
    return (
      models: [
        for (final model in decoded)
          if (model case Some(:final value)) value,
      ],
      unreadable: decoded.where((model) => model.isNone()).length,
    );
  });
}

/// Turning stored models into domain values.
extension ValidStoredModels<M> on StoredModels<M> {
  /// The models that [toDomain] accepts, in order. When any entry was
  /// unreadable or not valid, [onSkipped] is told how many were left out,
  /// so the caller can report it.
  List<D> valid<D>(
    Option<D> Function(M model) toDomain, {
    required void Function(int count) onSkipped,
  }) {
    final values = [
      for (final model in models)
        if (toDomain(model) case Some(:final value)) value,
    ];
    final skipped = unreadable + models.length - values.length;
    if (skipped > 0) onSkipped(skipped);
    return values;
  }
}
