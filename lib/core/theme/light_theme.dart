import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    primary: Color(0xFF4A70A9),
    primaryContainer: Color(0xFF8FABD4),
    secondary: Color(0xFFEFECE3),
  ),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    titleTextStyle: TextStyle(color: Color(0xFF4A70A9), fontSize: 17.sp),
    iconTheme: IconThemeData(color: Color(0xFF4A70A9)),
    centerTitle: true,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStateProperty.all(Color(0xFF4A70A9)),
      foregroundColor: WidgetStateProperty.all(Color(0xFFFFFCFC)),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      textStyle: WidgetStateProperty.all(
        TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500),
      ),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(foregroundColor: WidgetStateProperty.all(Colors.black)),
  ),

  textTheme: TextTheme(
    headlineLarge: TextStyle(
      color: Color(0xFFF1F3E0),
      fontSize: 28.sp,
      fontWeight: FontWeight.bold,
    ),
    bodyMedium: TextStyle(
      color: Color(0xFFF1F3E0),
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      color: Color(0xFFF1F3E0),
      fontSize: 11.sp,
      fontWeight: FontWeight.w400,
    ),
    bodyLarge: TextStyle(
      color: Color(0xFFF1F3E0),
      fontSize: 20.sp,
      fontWeight: FontWeight.w400,
    ),
    titleMedium: TextStyle(
      color: Color(0xFFF1F3E0),
      fontSize: 15.sp,
      fontWeight: FontWeight.w500,
    ),
    titleSmall: TextStyle(
      color: Color(0xFFF1F3E0),
      fontSize: 13.sp,
      fontWeight: FontWeight.w500,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    hintStyle: TextStyle(color: Color(0xFF9E9E9E)),
    filled: true,
    fillColor: Colors.white,
    focusColor: Color(0xFFD1D5DB),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.red, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Color(0xFF8FABD4), width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Color(0xFFD1D5DB), width: 1.5),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Color(0xFFD1D5DB), width: 1),
    ),
  ),
  checkboxTheme: CheckboxThemeData(
    side: BorderSide(color: Color(0xFFD1D5DB), width: 2),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
  ),
  iconTheme: IconThemeData(color: Color(0xFFEAE0CF)),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(
      color: Color(0xFFEAE0CF),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
  ),
  dividerTheme: DividerThemeData(color: Color(0xFF4A70A9), thickness: 1.3),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: Color(0xFF4A70A9),
    selectionColor: Color(0x5E005B9C),
    selectionHandleColor: Color(0xFF4A70A9),
  ),
  dropdownMenuTheme: DropdownMenuThemeData(
    textStyle: TextStyle(
      color: Color(0xFF4A70A9),
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
    ),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF4A70A9),
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    extendedTextStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
  ),
);
