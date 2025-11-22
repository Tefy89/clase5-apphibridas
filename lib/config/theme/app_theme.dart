import 'package:flutter/material.dart';

const Color _customColor = Color.fromARGB(255, 109, 2, 2);

const List<Color> _colorThemes = [
  _customColor,
  Colors.green,
  Colors.blue,
  Color.fromARGB(255, 48, 105, 112),
  Colors.brown,
  Colors.orange,
  Colors.indigo

];

class AppTheme {
  final int selectedColor;

  AppTheme({ this.selectedColor = 0})
  : assert(selectedColor >=0 && selectedColor <= _colorThemes.length -1, 
        'Colors must be between 0 and ${_colorThemes.length}');

  ThemeData theme(){
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorThemes[selectedColor],
      //brightness: Brightness.dark
    );
  }

}