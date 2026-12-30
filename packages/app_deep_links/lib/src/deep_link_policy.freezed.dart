// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deep_link_policy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeepLinkPolicy {

 ISet<String> get schemes; ISet<String> get hosts;



@override
bool operator ==(Object other) {
  final _this = this as DeepLinkPolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepLinkPolicy&&const DeepCollectionEquality().equals(other.schemes, _this.schemes)&&const DeepCollectionEquality().equals(other.hosts, _this.hosts));
}


@override
int get hashCode {
  final _this = this as DeepLinkPolicy;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.schemes),const DeepCollectionEquality().hash(_this.hosts));
}

@override
String toString() {
  final _this = this as DeepLinkPolicy;
  return 'DeepLinkPolicy(schemes: ${_this.schemes}, hosts: ${_this.hosts})';
}


}





/// @nodoc


class _DeepLinkPolicy extends DeepLinkPolicy {
  const _DeepLinkPolicy(this.schemes, this.hosts): super._();
  

@override final  ISet<String> schemes;
@override final  ISet<String> hosts;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeepLinkPolicy&&const DeepCollectionEquality().equals(other.schemes, schemes)&&const DeepCollectionEquality().equals(other.hosts, hosts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(schemes),const DeepCollectionEquality().hash(hosts));
}

@override
String toString() {
    return 'DeepLinkPolicy._internal(schemes: $schemes, hosts: $hosts)';
}


}




// dart format on
