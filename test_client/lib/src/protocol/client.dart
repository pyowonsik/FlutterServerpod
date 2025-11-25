/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'dart:async' as _i2;
import 'package:test_client/src/protocol/greeting.dart' as _i3;
import 'package:test_client/src/protocol/memo.dart' as _i4;
import 'protocol.dart' as _i5;

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i1.EndpointRef {
  EndpointGreeting(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i2.Future<_i3.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i3.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// 메모 엔드포인트
/// {@category Endpoint}
class EndpointMemo extends _i1.EndpointRef {
  EndpointMemo(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'memo';

  /// 메모 목록 조회
  _i2.Future<List<_i4.Memo>> getMemos() =>
      caller.callServerEndpoint<List<_i4.Memo>>(
        'memo',
        'getMemos',
        {},
      );

  /// 메모 생성
  _i2.Future<_i4.Memo> createMemo(_i4.Memo memo) =>
      caller.callServerEndpoint<_i4.Memo>(
        'memo',
        'createMemo',
        {'memo': memo},
      );

  /// 메모 수정
  _i2.Future<_i4.Memo> updateMemo(_i4.Memo memo) =>
      caller.callServerEndpoint<_i4.Memo>(
        'memo',
        'updateMemo',
        {'memo': memo},
      );

  /// 메모 삭제
  _i2.Future<bool> deleteMemo(int id) => caller.callServerEndpoint<bool>(
        'memo',
        'deleteMemo',
        {'id': id},
      );

  /// 메모 상세 조회
  _i2.Future<_i4.Memo?> getMemo(int id) => caller.callServerEndpoint<_i4.Memo?>(
        'memo',
        'getMemo',
        {'id': id},
      );
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    _i1.AuthenticationKeyManager? authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )? onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
          host,
          _i5.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    greeting = EndpointGreeting(this);
    memo = EndpointMemo(this);
  }

  late final EndpointGreeting greeting;

  late final EndpointMemo memo;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
        'greeting': greeting,
        'memo': memo,
      };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {};
}
