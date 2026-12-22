import 'dart:async';

import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/assign_tag.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/create_tag.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/get_available_tags.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import '../../support/admin_order_fixtures.dart';

void main() {
  late FakeAdminOrders repository;
  late ItemTagCubit cubit;

  ItemTagReady ready() => cubit.state as ItemTagReady;

  setUp(() {
    repository = FakeAdminOrders();
    cubit = ItemTagCubit(
      GetAvailableTags(repository),
      CreateTag(repository),
      AssignTag(repository),
      201,
    );
  });
  tearDown(() => cubit.close());

  test('starts loading and then lists the available tags', () async {
    expect(cubit.state, isA<ItemTagLoading>());
    await cubit.load();
    expect(ready().tags.map((tag) => tag.tagCode), ['A1', 'B1']);
    expect(ready().selectedId, isNull);
  });

  test('a failed load can be retried', () async {
    repository.tagsFailure = const Failure.tooManyRequests();
    await cubit.load();
    expect(cubit.state, const ItemTagState.failed(Failure.tooManyRequests()));
    expect(
      (cubit.state as ItemTagFailed).failure.message,
      AppStrings.tooManyRequestsError,
    );
    repository.tagsFailure = null;
    await cubit.load();
    expect(ready().tags, hasLength(2));
  });

  test('selecting a tag keeps only the latest choice', () async {
    await cubit.load();
    cubit
      ..select(1)
      ..select(2);
    expect(ready().selectedId, 2);
  });

  test('a new code joins the list and is selected', () async {
    await cubit.load();
    cubit.select(1);
    expect(await cubit.create(' c1 '), isTrue);
    expect(repository.createdCodes, ['c1']);
    expect(ready().tags.last.tagCode, 'c1');
    expect(ready().selectedId, ready().tags.last.tagID);
  });

  test('a code that already exists selects the existing tag', () async {
    await cubit.load();
    await cubit.create('a1');
    expect(ready().selectedId, 1);
  });

  test('a rejected code keeps the list, the choice and the message', () async {
    await cubit.load();
    cubit.select(2);
    repository.createTagReply = const Left(
      Failure.api(serverMessage: 'Tag already exists'),
    );
    expect(await cubit.create('A1'), isFalse);
    expect(ready().tags, hasLength(2));
    expect(ready().selectedId, 2);
    expect(ready().failure?.message, 'Tag already exists');
    expect(ready().isAdding, isFalse);
  });

  test('a created code still counts when the list cannot reload', () async {
    await cubit.load();
    repository.tagsFailure = const Failure.network();
    expect(await cubit.create('C1'), isTrue);
    expect(ready().failure, const Failure.network());
    expect(ready().tags, hasLength(2));
  });

  test('assigning needs a chosen tag', () async {
    await cubit.load();
    await cubit.assign();
    expect(repository.assignRequests, isEmpty);
    expect(cubit.state, isA<ItemTagReady>());
  });

  test('assigns the chosen tag to the item and finishes', () async {
    await cubit.load();
    cubit.select(2);
    await cubit.assign();
    expect(repository.assignRequests, [(201, 2)]);
    expect(cubit.state, isA<ItemTagAssigned>());
  });

  test('a failed assignment keeps the choice for another try', () async {
    await cubit.load();
    cubit.select(1);
    repository.assignTagReply = const Left(Failure.server());
    await cubit.assign();
    expect(ready().selectedId, 1);
    expect(ready().failure, const Failure.server());
    expect(ready().isAssigning, isFalse);
    repository.assignTagReply = const Right(unit);
    await cubit.assign();
    expect(cubit.state, isA<ItemTagAssigned>());
  });

  test('ignores taps while an assignment is running', () async {
    await cubit.load();
    cubit.select(1);
    repository.assignGate = Completer();
    final first = cubit.assign();
    expect(ready().isAssigning, isTrue);
    cubit.select(2);
    await cubit.assign();
    expect(await cubit.create('C1'), isFalse);
    repository.assignGate!.complete();
    await first;
    expect(repository.assignRequests, [(201, 1)]);
  });

  test('closing while assigning is safe', () async {
    await cubit.load();
    cubit.select(1);
    repository.assignGate = Completer();
    final pending = cubit.assign();
    await cubit.close();
    repository.assignGate!.complete();
    await pending;
  });

  test('empty list stays usable', () async {
    repository.availableTags.clear();
    await cubit.load();
    expect(ready().tags, isEmpty);
  });
}
