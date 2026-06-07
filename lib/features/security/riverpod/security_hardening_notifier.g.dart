// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'security_hardening_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SecurityHardeningNotifier)
final securityHardeningProvider = SecurityHardeningNotifierProvider._();

final class SecurityHardeningNotifierProvider
    extends $AsyncNotifierProvider<SecurityHardeningNotifier, SecurityState> {
  SecurityHardeningNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'securityHardeningProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$securityHardeningNotifierHash();

  @$internal
  @override
  SecurityHardeningNotifier create() => SecurityHardeningNotifier();
}

String _$securityHardeningNotifierHash() =>
    r'08501636d02936ece7ccee2d28b2f5c4c3f9bb6b';

abstract class _$SecurityHardeningNotifier
    extends $AsyncNotifier<SecurityState> {
  FutureOr<SecurityState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SecurityState>, SecurityState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SecurityState>, SecurityState>,
              AsyncValue<SecurityState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
