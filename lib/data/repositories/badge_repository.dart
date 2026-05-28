import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/badge.dart';

class BadgeRepository {
  final SharedPreferences _prefs;
  static const String _badgesKey = 'user_badges';
  static const String _pointsKey = 'user_points';
  
  BadgeRepository(this._prefs);
  
  Future<List<Badge>> getBadges() async {
    final String? badgesJson = _prefs.getString(_badgesKey);
    if (badgesJson == null) return [];
    
    final List<dynamic> decoded = jsonDecode(badgesJson);
    return decoded.map((json) => Badge.fromJson(json)).toList();
  }
  
  Future<void> saveBadge(Badge badge) async {
    final badges = await getBadges();
    badges.add(badge);
    final List<Map<String, dynamic>> badgesMap = badges.map((b) => b.toJson()).toList();
    await _prefs.setString(_badgesKey, jsonEncode(badgesMap));
  }
  
  Future<int> getTotalPoints() async {
    return _prefs.getInt(_pointsKey) ?? 0;
  }
  
  Future<void> addPoints(int points) async {
    final current = await getTotalPoints();
    await _prefs.setInt(_pointsKey, current + points);
  }
  
  Future<bool> hasBadge(String badgeId) async {
    final badges = await getBadges();
    return badges.any((b) => b.id == badgeId && b.isUnlocked);
  }
}