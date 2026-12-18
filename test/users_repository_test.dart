import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:module_control_2_flutter_advanced/features/users/users_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('UsersRepository tests', () {
    test('успішно отримує та декодує список користувачів', () async {
      final mockClient = MockClient((request) async {
        expect(
          request.url.toString(),
          'https://jsonplaceholder.typicode.com/users',
        );

        return http.Response(
          jsonEncode([
            {
              'id': 1,
              'name': 'Test User',
              'username': 'testuser',
              'email': 'test@example.com',
              'address': {
                'street': 'Test Street',
                'suite': 'Apt. 1',
                'city': 'Kyiv',
                'zipcode': '01001',
                'geo': {'lat': '50.45', 'lng': '30.52'}
              }
            }
          ]),
          200,
        );
      });

      final repository = UsersRepository(client: mockClient);
      final users = await repository.getUsers();

      expect(users, hasLength(1));
      expect(users.first.name, 'Test User');
      expect(users.first.address.city, 'Kyiv');

      mockClient.close();
    });

    test('обробляє статус 500', () async {
      final mockClient = MockClient((request) async {
        return http.Response('Server error', 500);
      });

      final repository = UsersRepository(client: mockClient);

      expect(
        () => repository.getUsers(),
        throwsA(isA<HttpException>()),
      );

      mockClient.close();
    });
  });
}
