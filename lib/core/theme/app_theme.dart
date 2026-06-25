import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const _primary = Color(0xFF8B5CF6);
  static const _secondary = Color(0xFF06D6A0);
  static const _tertiary = Color(0xFFFF6B9D);

  static const black = Color(0xFF000000);
  static const surface = Color(0xFF000000);
  static const surfaceElevated = Color(0xFF080808);
  static const surfaceCard = Color(0xFF0D0D0D);

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: black,
      canvasColor: black,
      colorScheme: const ColorScheme.dark(
        surface: black,
        surfaceContainerLowest: black,
        surfaceContainerLow: black,
        surfaceContainer: surfaceElevated,
        surfaceContainerHigh: surfaceCard,
        surfaceBright: surfaceCard,
        primary: _primary,
        secondary: _secondary,
        tertiary: _tertiary,
        onSurface: Color(0xFFF5F5F5),
        onSurfaceVariant: Color(0xFF9E9E9E),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(color: Color(0xFFF5F5F5), fontSize: 20, fontWeight: FontWeight.w600),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: black,
        indicatorColor: _primary.withAlpha(30),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _primary);
          }
          return const TextStyle(fontSize: 11, color: Color(0xFF6B6B6B));
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: _primary, size: 22);
          }
          return const IconThemeData(color: Color(0xFF6B6B6B), size: 22);
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: black,
        indicatorColor: _primary.withAlpha(25),
        labelType: NavigationRailLabelType.none,
        unselectedIconTheme: const IconThemeData(color: Color(0xFF6B6B6B)),
        selectedIconTheme: const IconThemeData(color: _primary),
        minExtendedWidth: 220,
      ),
      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        clipBehavior: Clip.antiAlias,
      ),
      dividerTheme: const DividerThemeData(color: Color(0xFF111111), thickness: 1),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Color(0xFF050505),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surfaceElevated,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: _primary,
        inactiveTrackColor: const Color(0xFF1A1A1A),
        thumbColor: _primary,
        overlayColor: _primary.withAlpha(20),
        trackHeight: 4,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return _primary;
          return const Color(0xFF6B6B6B);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return _primary.withAlpha(60);
          return const Color(0xFF1A1A1A);
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _primary, width: 1.5),
        ),
        hintStyle: const TextStyle(color: Color(0xFF6B6B6B)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(color: Color(0xFFF5F5F5), fontWeight: FontWeight.w700),
        headlineMedium: TextStyle(color: Color(0xFFF5F5F5), fontWeight: FontWeight.w600),
        titleLarge: TextStyle(color: Color(0xFFF5F5F5), fontWeight: FontWeight.w600),
        titleMedium: TextStyle(color: Color(0xFFF5F5F5), fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(color: Color(0xFFE0E0E0)),
        bodyMedium: TextStyle(color: Color(0xFFA0A0A0)),
        labelLarge: TextStyle(color: Color(0xFFF5F5F5), fontWeight: FontWeight.w500),
        labelSmall: TextStyle(color: Color(0xFF6B6B6B), letterSpacing: 1.0),
      ),
    );
  }

  static LinearGradient get accentGradient => const LinearGradient(
    colors: [_primary, _secondary], begin: Alignment.topLeft, end: Alignment.bottomRight,
  );

  static BoxDecoration cardStyle = BoxDecoration(
    color: surfaceCard,
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: Colors.white.withAlpha(6)),
  );
}
