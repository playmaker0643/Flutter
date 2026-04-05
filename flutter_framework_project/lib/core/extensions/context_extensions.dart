import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension ContextExtensions on BuildContext {
  // Theme Extensions
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  
  // MediaQuery Extensions
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => MediaQuery.of(this).size;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  double get statusBarHeight => MediaQuery.of(this).padding.top;
  double get bottomPadding => MediaQuery.of(this).padding.bottom;
  double get devicePixelRatio => MediaQuery.of(this).devicePixelRatio;
  
  // Screen Size Helpers
  bool get isSmallScreen => screenWidth < 360;
  bool get isMediumScreen => screenWidth >= 360 && screenWidth < 600;
  bool get isLargeScreen => screenWidth >= 600 && screenWidth < 900;
  bool get isExtraLargeScreen => screenWidth >= 900;
  
  // Orientation
  bool get isPortrait => MediaQuery.of(this).orientation == Orientation.portrait;
  bool get isLandscape => MediaQuery.of(this).orientation == Orientation.landscape;
  
  // Navigation Extensions
  void pop<T>([T? result]) => Navigator.of(this).pop(result);
  
  Future<T?> push<T>(Widget page) => Navigator.of(this).push(
    MaterialPageRoute(builder: (_) => page),
  );
  
  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) => 
    Navigator.of(this).pushNamed(routeName, arguments: arguments);
  
  Future<T?> pushReplacement<T>(Widget page) => Navigator.of(this).pushReplacement(
    MaterialPageRoute(builder: (_) => page),
  );
  
  Future<T?> pushReplacementNamed<T>(String routeName, {Object? arguments}) => 
    Navigator.of(this).pushReplacementNamed(routeName, arguments: arguments);
  
  Future<T?> pushAndRemoveUntil<T>(Widget page, RoutePredicate predicate) => 
    Navigator.of(this).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => page),
      predicate,
    );
  
  Future<T?> pushNamedAndRemoveUntil<T>(String routeName, RoutePredicate predicate, {Object? arguments}) => 
    Navigator.of(this).pushNamedAndRemoveUntil(routeName, predicate, arguments: arguments);
  
  // Snackbar Extensions
  void showSnackBar(
    String message, {
    bool isError = false,
    bool isSuccess = false,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError 
          ? colorScheme.error 
          : isSuccess 
            ? Colors.green 
            : colorScheme.surface,
        duration: duration,
        action: action,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }
  
  void hideSnackBar() {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
  }
  
  // Dialog Extensions
  Future<T?> showAppDialog<T>({
    required Widget child,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: this,
      barrierDismissible: barrierDismissible,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: child,
      ),
    );
  }
  
  Future<T?> showBottomSheet<T>({
    required Widget child,
    bool isScrollControlled = true,
    bool enableDrag = true,
  }) {
    return showModalBottomSheet<T>(
      context: this,
      isScrollControlled: isScrollControlled,
      enableDrag: enableDrag,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => child,
    );
  }
  
  // Focus Extensions
  void unfocus() => FocusScope.of(this).unfocus();
  
  void requestFocus(FocusNode node) => FocusScope.of(this).requestFocus(node);
  
  // Color Extensions
  Color get adaptiveBackgroundColor => 
    Theme.of(this).brightness == Brightness.dark 
      ? colorScheme.surface 
      : colorScheme.background;
  
  Color get adaptiveTextColor => 
    Theme.of(this).brightness == Brightness.dark 
      ? colorScheme.onSurface 
      : colorScheme.onBackground;
}
