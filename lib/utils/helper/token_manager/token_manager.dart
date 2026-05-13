import 'package:barber_app/data/local/shared_prefe.dart';
import 'package:barber_app/utils/app_const/app_const.dart';
import 'package:flutter/foundation.dart';

class TokenManager {
  static const String _keyEmail = "currentUserEmail";
  static const String _keyBusinessCreated = "isBusinessCreated";
  static const String _keyFoundedMember = "isFoundedMember";
  static const String _keyActivePlanId = "activePlanId";

  /// Save login data locally
  static Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required String email,
    required String role,
  }) async {
    await SharePrefsHelper.setString(AppConstants.bearerToken, accessToken);
    await SharePrefsHelper.setString(AppConstants.refreshToken, refreshToken);
    await SharePrefsHelper.setString(_keyEmail, email);
    await SharePrefsHelper.setString(AppConstants.role, role);
    debugPrint("Tokens and user data saved successfully.");
  }

  /// Check if the user has an active access token
  static Future<bool> hasToken() async {
    final token = await getAccessToken();
    return token.isNotEmpty;
  }

  /// Get Access Token
  static Future<String> getAccessToken() async {
    return await SharePrefsHelper.getString(AppConstants.bearerToken);
  }

  /// Get Refresh Token
  static Future<String> getRefreshToken() async {
    return await SharePrefsHelper.getString(AppConstants.refreshToken);
  }

  /// Get Current User Email
  static Future<String> getEmail() async {
    return await SharePrefsHelper.getString(_keyEmail);
  }

  /// Get Current User Role
  static Future<String> getRole() async {
    return await SharePrefsHelper.getString(AppConstants.role);
  }

  /// Business Created Flag
  static Future<void> setBusinessCreated(bool value) async {
    await SharePrefsHelper.setBool(_keyBusinessCreated, value);
  }

  static Future<bool> isBusinessCreated() async {
    return await SharePrefsHelper.getBool(_keyBusinessCreated) ?? false;
  }

  /// Founded Member Flag
  static Future<void> setFoundedMember(bool value) async {
    await SharePrefsHelper.setBool(_keyFoundedMember, value);
  }

  static Future<bool> isFoundedMember() async {
    return await SharePrefsHelper.getBool(_keyFoundedMember) ?? false;
  }

  /// Active Plan Flag
  static Future<void> setActivePlanId(String planId) async {
    await SharePrefsHelper.setString(_keyActivePlanId, planId);
  }

  static Future<String> getActivePlanId() async {
    return await SharePrefsHelper.getString(_keyActivePlanId);
  }

  /// Clear all login-related data
  static Future<void> clearTokens() async {
    await SharePrefsHelper.remove(AppConstants.bearerToken);
    await SharePrefsHelper.remove(AppConstants.refreshToken);
    await SharePrefsHelper.remove(AppConstants.role);
    await SharePrefsHelper.remove(_keyBusinessCreated);
    await SharePrefsHelper.remove(_keyFoundedMember);
    // Note: If you want to remember the email for next login, don't clear email.
    // However, for strict logout, clearing it is safer.
    // await SharePrefsHelper.remove(_keyEmail); // Kept if you need it for auto-filling login screen.
    debugPrint("Tokens cleared.");
  }
}
