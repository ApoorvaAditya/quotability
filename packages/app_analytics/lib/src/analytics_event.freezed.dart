// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnalyticsName {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as AnalyticsName;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsName&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as AnalyticsName;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as AnalyticsName;
  return 'AnalyticsName(value: ${_this.value})';
}


}





/// @nodoc


class _AnalyticsName extends AnalyticsName {
  const _AnalyticsName(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalyticsName&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'AnalyticsName._internal(value: $value)';
}


}




/// @nodoc
mixin _$AnalyticsEvent {

 AnalyticsName get name; IMap<AnalyticsName, AnalyticsValue> get parameters;



@override
bool operator ==(Object other) {
  final _this = this as AnalyticsEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsEvent&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.parameters, _this.parameters) || other.parameters == _this.parameters));
}


@override
int get hashCode {
  final _this = this as AnalyticsEvent;
  return Object.hash(runtimeType,_this.name,_this.parameters);
}

@override
String toString() {
  final _this = this as AnalyticsEvent;
  return 'AnalyticsEvent(name: ${_this.name}, parameters: ${_this.parameters})';
}


}





/// @nodoc


class _AnalyticsEvent extends AnalyticsEvent {
  const _AnalyticsEvent(this.name, this.parameters): super._();
  

@override final  AnalyticsName name;
@override final  IMap<AnalyticsName, AnalyticsValue> parameters;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalyticsEvent&&(identical(other.name, name) || other.name == name)&&(identical(other.parameters, parameters) || other.parameters == parameters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,parameters);
}

@override
String toString() {
    return 'AnalyticsEvent._internal(name: $name, parameters: $parameters)';
}


}




// dart format on
