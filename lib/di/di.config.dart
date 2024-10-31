// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:quotability/quotes/application/application.dart' as _i4;
import 'package:quotability/quotes/application/quotes_service/i_quotes_service.dart'
    as _i1053;
import 'package:quotability/quotes/application/quotes_service/quotes_service.dart'
    as _i955;
import 'package:quotability/quotes/presentation/bloc/quotes_bloc.dart' as _i702;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i1053.IQuotesService>(() => _i955.QuotesService());
    gh.factory<_i702.QuotesBloc>(
        () => _i702.QuotesBloc(quotesService: gh<_i4.IQuotesService>()));
    return this;
  }
}
