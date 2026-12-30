import 'package:flutter/material.dart';
import 'package:rahhal/controllers/explore_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/models/trip_plan.dart';
import 'package:rahhal/models/user_profile.dart';

// State of pages and sheets that have a form. Each one is created by a
// ChangeNotifierProvider when the page opens and disposed when it closes, so
// the pages themselves can stay StatelessWidgets.

/// Sign in and Sign up fields.
class AuthFormController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }
}

/// Write a review: rating and text.
class ReviewFormController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final text = TextEditingController();
  double _rating = 5;

  double get rating => _rating;

  void setRating(double value) {
    _rating = value;
    notifyListeners();
  }

  @override
  void dispose() {
    text.dispose();
    super.dispose();
  }
}

/// Edit profile: starts from the current profile.
class ProfileFormController extends ChangeNotifier {
  ProfileFormController(UserProfile profile)
      : name = TextEditingController(text: profile.name),
        country = TextEditingController(text: profile.country),
        _avatar = profile.avatarIndex;

  final formKey = GlobalKey<FormState>();
  final TextEditingController name;
  final TextEditingController country;
  int _avatar;

  int get avatar => _avatar;

  void setAvatar(int value) {
    _avatar = value;
    notifyListeners();
  }

  @override
  void dispose() {
    name.dispose();
    country.dispose();
    super.dispose();
  }
}

/// Booking page: chosen date and number of guests.
class BookingDraftController extends ChangeNotifier {
  DateTime _date = DateTime.now().add(const Duration(days: 3));
  int _guests = 2;

  DateTime get date => _date;
  int get guests => _guests;

  void setDate(DateTime value) {
    _date = value;
    notifyListeners();
  }

  void setGuests(int value) {
    _guests = value;
    notifyListeners();
  }
}

/// Explore filter sheet: works on a copy until "Show results" is pressed.
class FilterDraftController extends ChangeNotifier {
  FilterDraftController(ExploreController explore)
      : _sort = explore.sort,
        _rating = explore.minRating,
        _price = explore.maxPrice;

  ExploreSort _sort;
  double _rating;
  int? _price;

  ExploreSort get sort => _sort;
  double get rating => _rating;
  int? get price => _price;

  void setSort(ExploreSort value) {
    _sort = value;
    notifyListeners();
  }

  void setRating(double value) {
    _rating = value;
    notifyListeners();
  }

  void setPrice(int? value) {
    _price = value;
    notifyListeners();
  }

  void reset() {
    _sort = ExploreSort.topRated;
    _rating = 0;
    _price = null;
    notifyListeners();
  }
}

/// Trip details sheet: works on a copy until "Save" is pressed.
class TripEditDraftController extends ChangeNotifier {
  TripEditDraftController(TripController trip)
      : name = TextEditingController(text: trip.name),
        _start = trip.startDate,
        _style = trip.style,
        _travelers = trip.travelers;

  final TextEditingController name;
  DateTime? _start;
  TravelStyle _style;
  int _travelers;

  DateTime? get start => _start;
  TravelStyle get style => _style;
  int get travelers => _travelers;

  void setStart(DateTime? value) {
    _start = value;
    notifyListeners();
  }

  void setStyle(TravelStyle value) {
    _style = value;
    notifyListeners();
  }

  void setTravelers(int value) {
    _travelers = value;
    notifyListeners();
  }

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }
}
