import 'package:flutter/foundation.dart';
import 'package:rahhal/models/user_profile.dart';
import 'package:rahhal/repositories/auth_repository.dart';

class AuthController extends ChangeNotifier {
  AuthController(this._repository) : _profile = _repository.current();

  final AuthRepository _repository;

  UserProfile _profile;
  bool _busy = false;

  UserProfile get profile => _profile;
  bool get busy => _busy;
  bool get signedIn => _profile.signedIn;

  Future<void> signIn(String email, String password) async {
    _busy = true;
    notifyListeners();
    _profile = await _repository.signIn(email, password);
    _busy = false;
    notifyListeners();
  }

  Future<void> signUp(String name, String email, String password) async {
    _busy = true;
    notifyListeners();
    _profile = await _repository.signUp(name, email, password);
    _busy = false;
    notifyListeners();
  }

  void updateProfile({String? name, String? country, int? avatarIndex}) {
    _profile = _repository.update(
      _profile.copyWith(name: name, country: country, avatarIndex: avatarIndex),
    );
    notifyListeners();
  }

  void signOut() {
    _repository.signOut();
    _profile = _repository.current();
    notifyListeners();
  }
}
