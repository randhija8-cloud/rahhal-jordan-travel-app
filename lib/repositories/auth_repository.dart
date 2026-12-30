import 'package:rahhal/core/storage/prefs_store.dart';
import 'package:rahhal/models/user_profile.dart';

abstract class AuthRepository {
  UserProfile current();
  Future<UserProfile> signIn(String email, String password);
  Future<UserProfile> signUp(String name, String email, String password);
  UserProfile update(UserProfile profile);
  void signOut();
}

/// Demo-only authentication. Nothing is verified against a server, and no
/// password is ever stored. Only the signed-in profile is saved on the device,
/// so the user lands on Home the next time the app opens.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl._internal() {
    final saved = PrefsStore().getJson(_key);
    if (saved is Map<String, dynamic>) {
      _profile = UserProfile.fromJson(saved);
    }
  }
  static final AuthRepositoryImpl _instance = AuthRepositoryImpl._internal();
  factory AuthRepositoryImpl() => _instance;

  static const _key = 'auth.profile.v1';

  UserProfile _profile = UserProfile.guest;

  void _persist() => PrefsStore().setJson(_key, _profile.toJson());

  @override
  UserProfile current() => _profile;

  @override
  Future<UserProfile> signIn(String email, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    final remembered =
        _profile.email.toLowerCase() == email.toLowerCase() && _profile.name.isNotEmpty;
    final name = email.split('@').first;
    _profile = _profile.copyWith(
      name: remembered ? _profile.name : (name.isEmpty ? 'Traveler' : name),
      email: email,
      signedIn: true,
    );
    _persist();
    return _profile;
  }

  @override
  Future<UserProfile> signUp(String name, String email, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    _profile = _profile.copyWith(name: name, email: email, signedIn: true);
    _persist();
    return _profile;
  }

  @override
  UserProfile update(UserProfile profile) {
    _profile = profile;
    _persist();
    return _profile;
  }

  /// Keeps name, email and avatar so the sign-in form can be remembered, but
  /// marks the user as signed out.
  @override
  void signOut() {
    _profile = _profile.copyWith(signedIn: false);
    _persist();
  }
}
