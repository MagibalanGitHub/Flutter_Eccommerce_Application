import 'package:chopper/chopper.dart';
import 'package:chopper/chopper.dart' as Chopper;
import 'package:ls_application/generated/auth_api.swagger.dart';

class MALoginRepository {
  final AuthApi _api;

  MALoginRepository()
    : _api = AuthApi.create(
        baseUrl: Uri.parse("https://mobile-team-test-api.onrender.com"),
      );

  Future<Chopper.Response<UsersLogInPost$Response>> login({
    required UsersLogInPost$RequestBody$User userResponse,
  }) {
    final requestBody = UsersLogInPost$RequestBody(user: userResponse);
    return _api.usersLogInPost(body: requestBody);
  }
}
