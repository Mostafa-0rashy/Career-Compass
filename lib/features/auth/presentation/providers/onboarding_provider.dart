import 'package:career_compass_flutter/features/auth/domain/entity/user.dart';
import 'package:career_compass_flutter/features/auth/domain/usecases/onboarding_survey_usecase.dart';
import 'package:flutter/material.dart';

class OnboardingProvider with ChangeNotifier {

  User _currentUser = User();
  User get currentUser => _currentUser; 

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage; 
  String? get errorMessage => _errorMessage;


  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    _isLoading = false; // Stop loading on error
    notifyListeners();
  }

  void clearErrorMessage() {
    _errorMessage = null;
    notifyListeners();
  }


}