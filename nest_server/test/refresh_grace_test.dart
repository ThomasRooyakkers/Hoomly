import 'dart:async';

import 'package:nest_server/src/auth/refresh_grace.dart';
import 'package:test/test.dart';

void main() {
  late DateTime now;
  late RefreshGrace<String> grace;
  late int calls;

  setUp(() {
    now = DateTime.utc(2026, 12, 4, 12);
    grace = RefreshGrace<String>(
      clock: () => now,
      nextToken: (result) => 'next of $result',
    );
    calls = 0;
  });

  Future<String> refresh() async => 'tokens ${++calls}';

  test('the same token within the window gets the same result', () async {
    expect(await grace.run('a', refresh), 'tokens 1');
    // The phone was locked while the reply was on its way.
    now = now.add(const Duration(hours: 23, minutes: 59));
    expect(await grace.run('a', refresh), 'tokens 1');
    expect(calls, 1);
  });

  test('concurrent refreshes with the same token share one call', () async {
    final gate = Completer<void>();
    Future<String> slow() async {
      await gate.future;
      return refresh();
    }

    final first = grace.run('a', slow);
    final second = grace.run('a', slow);
    gate.complete();
    expect(await Future.wait([first, second]), ['tokens 1', 'tokens 1']);
    expect(calls, 1);
  });

  test('after the window the token reaches the refresh again', () async {
    await grace.run('a', refresh);
    now = now.add(const Duration(hours: 24));
    expect(await grace.run('a', refresh), 'tokens 2');
  });

  test(
    'once the new token is used, the old one is no longer remembered',
    () async {
      expect(await grace.run('a', refresh), 'tokens 1');
      expect(await grace.run('next of tokens 1', refresh), 'tokens 2');
      expect(grace.remembers('a'), isFalse);
      expect(grace.remembers('next of tokens 1'), isTrue);
      expect(grace.length, 1);
    },
  );

  test('different tokens are refreshed separately', () async {
    expect(await grace.run('a', refresh), 'tokens 1');
    expect(await grace.run('b', refresh), 'tokens 2');
  });

  test('a failed refresh is not remembered', () async {
    await expectLater(
      grace.run('a', () async => throw StateError('lost')),
      throwsStateError,
    );
    expect(grace.length, 0);
    expect(await grace.run('a', refresh), 'tokens 1');
  });

  test('old entries are dropped', () async {
    await grace.run('a', refresh);
    now = now.add(const Duration(hours: 25));
    await grace.run('b', refresh);
    expect(grace.length, 1);
  });

  test('remembers tells whether run would reuse a result', () async {
    expect(grace.remembers('a'), isFalse);
    await grace.run('a', refresh);
    expect(grace.remembers('a'), isTrue);
    now = now.add(const Duration(hours: 24));
    expect(grace.remembers('a'), isFalse);
  });
}
