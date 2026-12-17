import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:modular_control/users_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('успішна відповідь повертає список користувачів', () async {
    final mockClient = MockClient((request) async {
      return http.Response(
        jsonEncode([
          {
            'id': 1,
            'name': 'Leanne Graham',
            'email': 'Sincere@april.biz',
            'address': {
              'street': 'Kulas Light',
              'suite': 'Apt. 556',
              'city': 'Gwenborough',
              'zipcode': '92998-3874'
            }
          }
        ]),
        200,
      );
    });

    final repo = UsersRepository(client: mockClient);
    final users = await repo.fetchUsers();

    expect(users, isNotEmpty);
    expect(users.first.name, 'Leanne Graham');
  });

  test('статус 500 кидає виняток', () async {
    final mockClient = MockClient((request) async {
      return http.Response('Server Error', 500);
    });

    final repo = UsersRepository(client: mockClient);
    expect(() => repo.fetchUsers(), throwsA(isA<Exception>()));
  });
}
