class UserPreference {
  final bool isDarkMode;
  final String userName;
  final bool hasSeenOnboarding;

  UserPreference({
    this.isDarkMode = false,
    this.userName = 'User',
    this.hasSeenOnboarding = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'isDarkMode': isDarkMode,
      'userName': userName,
      'hasSeenOnboarding': hasSeenOnboarding,
    };
  }

  factory UserPreference.fromMap(Map<String, dynamic> map) {
    return UserPreference(
      isDarkMode: map['isDarkMode'] ?? false,
      userName: map['userName'] ?? 'User',
      hasSeenOnboarding: map['hasSeenOnboarding'] ?? false,
    );
  }
}