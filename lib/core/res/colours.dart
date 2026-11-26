import 'dart:ui';

class RizHexColor extends Color {

  RizHexColor(this.hexColor) : super(_getColorFromHex(hexColor));

  final String hexColor;

  static int _getColorFromHex (String hexColor) {
    var colorCode = hexColor.trim().toUpperCase().replaceAll('#', '');
    if (colorCode.length == 6) {
      colorCode = 'FF$colorCode';
    }
    return int.parse(colorCode, radix: 16);    // Here 'radix' means number base.
  }

/*
How to Use:
    Color myColor1 = RizHexColor("b47039");
    Color myColor2 = RizHexColor("#b47039");
    Color myColor4 = RizHexColor("#88b47039");  // If we wish to be use ARGB from
 */
}


class Colours {
  /* We lockup our class using this private constructor.
     For this we cannot instantiated. */
  const Colours._();

  static const gradient = [
    Color(0xFFEDF8FF),
    Color(0xFFFDC1E8),
    Color(0xFFFFFFFF),
    Color(0xFFFDFAE1)
  ];

  // static final primaryColor = RizHexColor('458cff');
  // static final naturalTextColor = RizHexColor('hexColor');

  static const primaryColor = Color(0xFF458CFF);

  static const naturalTextColor = Color(0xFF757C8E);

  static const physicsTileColor = Color(0xFFD3D5FE);
  static const scienceTileColor = Color(0xFFFFDFEA);
  static const chemistryTileColor = Color(0xFFFFE4F1);
  static const biologyTileColor = Color(0xFFCFE5FC);
  static const mathTileColor = Color(0xFFFFCECA);
  static const languageTileColor = Color(0xFFDAFFD6);
  static const literatureTileColor = Color(0xFFD5BEFB);

  static const redColor = Color(0xFFFF5C5C);
  static const greenColor = Color(0xFF2ACA6C);

  static const chatFieldColor = Color(0xFFF4F5F6);
  static const chatFieldDarkerColor = Color(0xFFE8E9EA);
  static const currentUserChatBubbleColor = Color(0xFF2196F3);
  static const otherUserChatBubbleColor = Color(0xFFEEEEEE);
  static const currentUserChatBubbleDarkerColor = Color(0xFF1976D2);
  static const otherUserChatBubbleDarkerColor = Color(0xFFE0E0E0);


}
