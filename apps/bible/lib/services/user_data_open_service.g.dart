// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_data_open_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userDataOpenService)
final userDataOpenServiceProvider = UserDataOpenServiceProvider._();

final class UserDataOpenServiceProvider
    extends
        $FunctionalProvider<
          UserDataOpenService,
          UserDataOpenService,
          UserDataOpenService
        >
    with $Provider<UserDataOpenService> {
  UserDataOpenServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userDataOpenServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userDataOpenServiceHash();

  @$internal
  @override
  $ProviderElement<UserDataOpenService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UserDataOpenService create(Ref ref) {
    return userDataOpenService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserDataOpenService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserDataOpenService>(value),
    );
  }
}

String _$userDataOpenServiceHash() =>
    r'196a9bcacc413e96c88612d03b6c99272b8324cf';
