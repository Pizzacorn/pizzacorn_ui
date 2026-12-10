// C:/Users/hola/StudioProjects/pizzacorn_ui/lib/src/text/textstyles.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/config.dart';

/// Enum para decidir qué familia usar
enum PizzacornFontType { primary, secondary }

/// Constructor de estilo de una familia de Google Fonts, p. ej. `GoogleFonts.poppins`.
typedef PizzacornFontBuilder = TextStyle Function({
  double? fontSize,
  double? letterSpacing,
  FontWeight? fontWeight,
  double? height,
  Color? color,
  TextDecoration? decoration,
  List<Shadow>? shadows,
});

/// Fuentes de Google Fonts disponibles sin registrar nada.
///
/// Se listan de forma explícita en vez de usar `GoogleFonts.getFont(nombre)`:
/// getFont obliga a incluir el catálogo completo de Google Fonts (~5 MB de JS
/// en web), mientras que así solo entra el código de estas familias.
final Map<String, PizzacornFontBuilder> pizzacornDefaultFontBuilders = {
  'Montserrat': GoogleFonts.montserrat,
  'Poppins': GoogleFonts.poppins,
  'Lato': GoogleFonts.lato,
  'Inter': GoogleFonts.inter,
  'Roboto': GoogleFonts.roboto,
  'Open Sans': GoogleFonts.openSans,
  'Raleway': GoogleFonts.raleway,
  'League Gothic': GoogleFonts.leagueGothic,
  'Work Sans': GoogleFonts.workSans,
  'Nunito': GoogleFonts.nunito,
  'DM Sans': GoogleFonts.dmSans,
  'Oswald': GoogleFonts.oswald,
};

/// Clase para mapear cada estilo a una familia
class PizzacornTextFonts {
  final PizzacornFontType big;
  final PizzacornFontType title;
  final PizzacornFontType subtitle;
  final PizzacornFontType body;
  final PizzacornFontType button;
  final PizzacornFontType caption;
  final PizzacornFontType small;

  const PizzacornTextFonts({
    this.big = PizzacornFontType.primary,
    this.title = PizzacornFontType.primary,
    this.subtitle = PizzacornFontType.primary,
    this.body = PizzacornFontType.secondary,
    this.button = PizzacornFontType.secondary,
    this.caption = PizzacornFontType.secondary,
    this.small = PizzacornFontType.secondary,
  });
}

class PizzacornTextStyleSet {
  final double size;
  final FontWeight fontWeight;

  const PizzacornTextStyleSet({
    this.size = 12,
    this.fontWeight = FontWeight.w400,
  });

  PizzacornTextStyleSet copyWith({double? size, FontWeight? fontWeight}) {
    return PizzacornTextStyleSet(
      size: size ?? this.size,
      fontWeight: fontWeight ?? this.fontWeight,
    );
  }
}

class PizzacornTextSet {
  final PizzacornTextStyleSet big;
  final PizzacornTextStyleSet title;
  final PizzacornTextStyleSet subtitle;
  final PizzacornTextStyleSet body;
  final PizzacornTextStyleSet button;
  final PizzacornTextStyleSet caption;
  final PizzacornTextStyleSet small;

  const PizzacornTextSet({
    this.big = const PizzacornTextStyleSet(
      size: 26,
      fontWeight: FontWeight.w600,
    ),
    this.title = const PizzacornTextStyleSet(
      size: 18,
      fontWeight: FontWeight.w600,
    ),
    this.subtitle = const PizzacornTextStyleSet(
      size: 16,
      fontWeight: FontWeight.w600,
    ),
    this.body = const PizzacornTextStyleSet(
      size: 12,
      fontWeight: FontWeight.w400,
    ),
    this.button = const PizzacornTextStyleSet(
      size: 12,
      fontWeight: FontWeight.w600,
    ),
    this.caption = const PizzacornTextStyleSet(
      size: 10,
      fontWeight: FontWeight.w400,
    ),
    this.small = const PizzacornTextStyleSet(
      size: 8,
      fontWeight: FontWeight.w400,
    ),
  });

  factory PizzacornTextSet.fromSizesAndWeights({
    required PizzacornTextSizes sizes,
    required PizzacornTextWeights weights,
  }) {
    return PizzacornTextSet(
      big: PizzacornTextStyleSet(size: sizes.big, fontWeight: weights.bold),
      title: PizzacornTextStyleSet(size: sizes.title, fontWeight: weights.bold),
      subtitle: PizzacornTextStyleSet(
        size: sizes.subtitle,
        fontWeight: weights.bold,
      ),
      body: PizzacornTextStyleSet(size: sizes.body, fontWeight: weights.normal),
      button: PizzacornTextStyleSet(
        size: sizes.button,
        fontWeight: weights.bold,
      ),
      caption: PizzacornTextStyleSet(
        size: sizes.caption,
        fontWeight: weights.normal,
      ),
      small: PizzacornTextStyleSet(
        size: sizes.small,
        fontWeight: weights.normal,
      ),
    );
  }

  PizzacornTextSet copyWith({
    PizzacornTextStyleSet? big,
    PizzacornTextStyleSet? title,
    PizzacornTextStyleSet? subtitle,
    PizzacornTextStyleSet? body,
    PizzacornTextStyleSet? button,
    PizzacornTextStyleSet? caption,
    PizzacornTextStyleSet? small,
  }) {
    return PizzacornTextSet(
      big: big ?? this.big,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      body: body ?? this.body,
      button: button ?? this.button,
      caption: caption ?? this.caption,
      small: small ?? this.small,
    );
  }

  PizzacornTextSizes toSizes() {
    return PizzacornTextSizes(
      big: big.size,
      title: title.size,
      subtitle: subtitle.size,
      body: body.size,
      button: button.size,
      caption: caption.size,
      small: small.size,
    );
  }
}

/// =================== CONFIG GLOBAL (Fonts, Sizes, Weights) ===================
class PizzacornTextConfig {
  static String primaryFontFamily = 'Montserrat';
  static String secondaryFontFamily = 'Montserrat';
  static bool primaryUppercase = false;
  static bool secondaryUppercase = false;

  static PizzacornTextSizes sizes = const PizzacornTextSizes();
  static PizzacornTextWeights weights = const PizzacornTextWeights();
  static PizzacornTextFonts fonts = const PizzacornTextFonts();
  static PizzacornTextSet textSet = PizzacornTextSet.fromSizesAndWeights(
    sizes: sizes,
    weights: weights,
  );

  /// Familias de Google Fonts que se pueden usar por nombre.
  static final Map<String, PizzacornFontBuilder> fontBuilders = {
    ...pizzacornDefaultFontBuilders,
  };

  /// Registra una familia de Google Fonts que no esté en la lista por defecto:
  /// `PizzacornTextConfig.registerFont('Barlow', GoogleFonts.barlow);`
  static void registerFont(String family, PizzacornFontBuilder builder) {
    fontBuilders[family.trim()] = builder;
  }

  static void configure({
    String? primaryFontFamily,
    String? secondaryFontFamily,
    bool? primaryUppercase,
    bool? secondaryUppercase,
    PizzacornTextSizes? sizes,
    PizzacornTextWeights? weights,
    PizzacornTextFonts? fonts,
    PizzacornTextSet? textSet,
  }) {
    if (primaryFontFamily != null && primaryFontFamily.trim().isNotEmpty) {
      PizzacornTextConfig.primaryFontFamily = primaryFontFamily.trim();
    }
    if (secondaryFontFamily != null && secondaryFontFamily.trim().isNotEmpty) {
      PizzacornTextConfig.secondaryFontFamily = secondaryFontFamily.trim();
    }
    if (primaryUppercase != null) {
      PizzacornTextConfig.primaryUppercase = primaryUppercase;
    }
    if (secondaryUppercase != null) {
      PizzacornTextConfig.secondaryUppercase = secondaryUppercase;
    }
    if (sizes != null) PizzacornTextConfig.sizes = sizes;
    if (weights != null) PizzacornTextConfig.weights = weights;
    if (fonts != null) PizzacornTextConfig.fonts = fonts;
    if (textSet != null) {
      PizzacornTextConfig.textSet = textSet;
      PizzacornTextConfig.sizes = textSet.toSizes();
    } else if (sizes != null || weights != null) {
      PizzacornTextConfig.textSet = PizzacornTextSet.fromSizesAndWeights(
        sizes: PizzacornTextConfig.sizes,
        weights: PizzacornTextConfig.weights,
      );
    }
  }
}

class PizzacornTextSizes {
  final double big;
  final double title;
  final double subtitle;
  final double body;
  final double button;
  final double caption;
  final double small;

  const PizzacornTextSizes({
    this.big = 26,
    this.title = 18,
    this.subtitle = 16,
    this.body = 12,
    this.button = 12,
    this.caption = 10,
    this.small = 8,
  });
}

class PizzacornTextWeights {
  final FontWeight normal;
  final FontWeight bold;

  const PizzacornTextWeights({
    this.normal = FontWeight.w400,
    this.bold = FontWeight.w600,
  });
}

/// =================== LÍNEAS ===================
const int MAXLINES = 5;

/// =================== GETTERS DINÁMICOS ===================
double get TEXT_BIG_SIZE => PizzacornTextConfig.textSet.big.size;
double get TEXT_TITLE_SIZE => PizzacornTextConfig.textSet.title.size;
double get TEXT_SUBTITLE_SIZE => PizzacornTextConfig.textSet.subtitle.size;
double get TEXT_BODY_SIZE => PizzacornTextConfig.textSet.body.size;
double get TEXT_BUTTON_SIZE => PizzacornTextConfig.textSet.button.size;
double get TEXT_CAPTION_SIZE => PizzacornTextConfig.textSet.caption.size;
double get TEXT_SMALL_SIZE => PizzacornTextConfig.textSet.small.size;

FontWeight get TEXT_BIG_WEIGHT => PizzacornTextConfig.textSet.big.fontWeight;
FontWeight get TEXT_TITLE_WEIGHT =>
    PizzacornTextConfig.textSet.title.fontWeight;
FontWeight get TEXT_SUBTITLE_WEIGHT =>
    PizzacornTextConfig.textSet.subtitle.fontWeight;
FontWeight get TEXT_BODY_WEIGHT => PizzacornTextConfig.textSet.body.fontWeight;
FontWeight get TEXT_BUTTON_WEIGHT =>
    PizzacornTextConfig.textSet.button.fontWeight;
FontWeight get TEXT_CAPTION_WEIGHT =>
    PizzacornTextConfig.textSet.caption.fontWeight;
FontWeight get TEXT_SMALL_WEIGHT =>
    PizzacornTextConfig.textSet.small.fontWeight;

FontWeight get WEIGHT_NORMAL => PizzacornTextConfig.weights.normal;
FontWeight get WEIGHT_BOLD => PizzacornTextConfig.weights.bold;

/// =================== WIDGETS ===================

// Helper para construir el texto sin Semantics
Widget _buildText(
  String text,
  TextStyle style, {
  required PizzacornFontType fontType,
  TextAlign textAlign = TextAlign.start,
  int? maxlines,
  TextOverflow textOverflow = TextOverflow.ellipsis,
  bool isUppercase = false,
}) {
  final bool configuredUppercase = fontType == PizzacornFontType.primary
      ? PizzacornTextConfig.primaryUppercase
      : PizzacornTextConfig.secondaryUppercase;

  return Text(
    isUppercase || configuredUppercase ? text.toUpperCase() : text,
    overflow: textOverflow,
    textAlign: textAlign,
    maxLines: maxlines == 0 ? null : maxlines,
    style: style,
  );
}

/// =================== BASE DE ESTILO UNIFICADA ===================
TextStyle getStyle({
  required PizzacornFontType fontType,
  required double size,
  required FontWeight weight,
  required Color color,
  double letterspacing = 0,
  bool shadow = false,
  bool underlined = false,
  bool strikethrough = false,
  double height = 1.2,
}) {
  final String family = (fontType == PizzacornFontType.primary)
      ? PizzacornTextConfig.primaryFontFamily
      : PizzacornTextConfig.secondaryFontFamily;

  List<TextDecoration> decorations = [];
  if (underlined) decorations.add(TextDecoration.underline);
  if (strikethrough) decorations.add(TextDecoration.lineThrough);

  final List<Shadow>? shadows = shadow
      ? [Shadow(blurRadius: 70, color: COLOR_SUBTEXT)]
      : null;
  final PizzacornFontBuilder? builder =
      PizzacornTextConfig.fontBuilders[family];

  if (builder != null) {
    return builder(
      fontSize: size,
      letterSpacing: letterspacing,
      fontWeight: weight,
      height: height,
      color: color,
      decoration: TextDecoration.combine(decorations),
      shadows: shadows,
    );
  }

  // 🔤 Familia no registrada: se usa tal cual (fuente incluida como asset).
  _warnUnregisteredFont(family);
  return TextStyle(
    fontFamily: family,
    fontSize: size,
    letterSpacing: letterspacing,
    fontWeight: weight,
    height: height,
    color: color,
    decoration: TextDecoration.combine(decorations),
    shadows: shadows,
  );
}

final Set<String> _warnedUnregisteredFonts = {};

void _warnUnregisteredFont(String family) {
  if (!kDebugMode || !_warnedUnregisteredFonts.add(family)) return;
  debugPrint(
    "🔤 pizzacorn_ui: la fuente '$family' no está registrada. Si es de Google "
    "Fonts, regístrala con PizzacornTextConfig.registerFont('$family', "
    "GoogleFonts.<metodo>); si no, debe estar incluida como asset.",
  );
}

TextStyle getStyleCustom(
  double size,
  FontWeight weight,
  Color color, {
  double letterspacing = 0,
  bool shadow = false,
  bool underlined = false,
  bool strikethrough = false,
  double height = 1.2,
}) {
  return getStyle(
    fontType: PizzacornFontType.primary,
    size: size,
    weight: weight,
    color: color,
    letterspacing: letterspacing,
    shadow: shadow,
    underlined: underlined,
    strikethrough: strikethrough,
    height: height,
  );
}

TextStyle getStyleSecondaryCustom(
  double size,
  FontWeight weight,
  Color color, {
  double letterspacing = 0,
  bool shadow = false,
  bool underlined = false,
  bool strikethrough = false,
  double height = 1.2,
}) {
  return getStyle(
    fontType: PizzacornFontType.secondary,
    size: size,
    weight: weight,
    color: color,
    letterspacing: letterspacing,
    shadow: shadow,
    underlined: underlined,
    strikethrough: strikethrough,
    height: height,
  );
}

/// =================== ESTILOS DINÁMICOS ===================

TextStyle styleBig({
  Color? color,
  FontWeight? fontWeight,
  double? fontSize,
  double letterspacing = 0,
  bool shadow = false,
  bool strikethrough = false,
  double height = 1.2,
}) {
  return getStyle(
    fontType: PizzacornTextConfig.fonts.big,
    size: fontSize ?? TEXT_BIG_SIZE,
    weight: fontWeight ?? TEXT_BIG_WEIGHT,
    color: color ?? COLOR_TEXT,
    letterspacing: letterspacing,
    shadow: shadow,
    strikethrough: strikethrough,
    height: height,
  );
}

TextStyle styleTitle({
  Color? color,
  FontWeight? fontWeight,
  double? size,
  bool strikethrough = false,
  double height = 1.2,
}) {
  return getStyle(
    fontType: PizzacornTextConfig.fonts.title,
    size: size ?? TEXT_TITLE_SIZE,
    weight: fontWeight ?? TEXT_TITLE_WEIGHT,
    color: color ?? COLOR_TEXT,
    strikethrough: strikethrough,
    height: height,
  );
}

TextStyle styleSubtitle({
  Color? color,
  FontWeight? fontWeight,
  double? size,
  bool strikethrough = false,
  double height = 1.2,
}) {
  return getStyle(
    fontType: PizzacornTextConfig.fonts.subtitle,
    size: size ?? TEXT_SUBTITLE_SIZE,
    weight: fontWeight ?? TEXT_SUBTITLE_WEIGHT,
    color: color ?? COLOR_TEXT,
    strikethrough: strikethrough,
    height: height,
  );
}

TextStyle styleBody({
  Color? color,
  FontWeight? fontWeight,
  double? size,
  bool shadow = false,
  bool strikethrough = false,
  double height = 1.2,
}) {
  return getStyle(
    fontType: PizzacornTextConfig.fonts.body,
    size: size ?? TEXT_BODY_SIZE,
    weight: fontWeight ?? TEXT_BODY_WEIGHT,
    color: color ?? COLOR_TEXT,
    shadow: shadow,
    strikethrough: strikethrough,
    height: height,
  );
}

TextStyle styleButton({
  Color? color,
  FontWeight? fontWeight,
  double? size,
  bool strikethrough = false,
  double height = 1.2,
}) {
  return getStyle(
    fontType: PizzacornTextConfig.fonts.button,
    size: size ?? TEXT_BUTTON_SIZE,
    weight: fontWeight ?? TEXT_BUTTON_WEIGHT,
    color: color ?? COLOR_TEXT,
    strikethrough: strikethrough,
    height: height,
  );
}

TextStyle styleCaption({
  Color? color,
  FontWeight? fontWeight,
  double? size,
  bool strikethrough = false,
  double height = 1.2,
}) {
  return getStyle(
    fontType: PizzacornTextConfig.fonts.caption,
    size: size ?? TEXT_CAPTION_SIZE,
    weight: fontWeight ?? TEXT_CAPTION_WEIGHT,
    color: color ?? COLOR_TEXT,
    strikethrough: strikethrough,
    height: height,
  );
}

TextStyle styleSmall({
  Color? color,
  FontWeight? fontWeight,
  double? size,
  bool strikethrough = false,
  double height = 1.2,
}) {
  return getStyle(
    fontType: PizzacornTextConfig.fonts.small,
    size: size ?? TEXT_SMALL_SIZE,
    weight: fontWeight ?? TEXT_SMALL_WEIGHT,
    color: color ?? COLOR_TEXT,
    strikethrough: strikethrough,
    height: height,
  );
}

/// =================== WIDGETS ===================

Widget TextBig(
  String text, {
  double? fontSize,
  Color? color,
  bool shadow = false,
  bool strikethrough = false,
  FontWeight? fontWeight,
  TextAlign textAlign = TextAlign.start,
  int maxlines = MAXLINES,
  TextOverflow textOverflow = TextOverflow.ellipsis,
  bool isUppercase = false,
}) {
  return _buildText(
    text,
    styleBig(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      shadow: shadow,
      strikethrough: strikethrough,
    ),
    fontType: PizzacornTextConfig.fonts.big,
    textAlign: textAlign,
    maxlines: maxlines,
    textOverflow: textOverflow,
    isUppercase: isUppercase,
  );
}

Widget TextTitle(
  String text, {
  double? fontSize,
  Color? color,
  bool shadow = false,
  bool strikethrough = false,
  FontWeight? fontWeight,
  TextAlign textAlign = TextAlign.start,
  int maxlines = MAXLINES,
  TextOverflow textOverflow = TextOverflow.ellipsis,
  bool isUppercase = false,
  double height = 1.2,
}) {
  return _buildText(
    text,
    styleTitle(
      size: fontSize,
      fontWeight: fontWeight,
      color: color,
      strikethrough: strikethrough,
      height: height,
    ),
    fontType: PizzacornTextConfig.fonts.title,
    textAlign: textAlign,
    maxlines: maxlines,
    textOverflow: textOverflow,
    isUppercase: isUppercase,
  );
}

Widget TextSubtitle(
  String text, {
  double? fontSize,
  Color? color,
  bool shadow = false,
  bool strikethrough = false,
  FontWeight? fontWeight,
  TextAlign textAlign = TextAlign.start,
  int maxlines = MAXLINES,
  TextOverflow textOverflow = TextOverflow.ellipsis,
  bool isUppercase = false,
  double height = 1.2,
}) {
  return _buildText(
    text,
    styleSubtitle(
      size: fontSize,
      fontWeight: fontWeight,
      color: color,
      strikethrough: strikethrough,
      height: height,
    ),
    fontType: PizzacornTextConfig.fonts.subtitle,
    textAlign: textAlign,
    maxlines: maxlines,
    textOverflow: textOverflow,
    isUppercase: isUppercase,
  );
}

Widget TextBody(
  String texto, {
  double? fontSize,
  Color? color,
  bool shadow = false,
  bool strikethrough = false,
  FontWeight? fontWeight,
  TextAlign textAlign = TextAlign.start,
  int? maxlines,
  TextOverflow textOverflow = TextOverflow.ellipsis,
  bool isUppercase = false,
  double height = 1.2,
}) {
  return _buildText(
    texto,
    styleBody(
      size: fontSize,
      fontWeight: fontWeight,
      color: color,
      shadow: shadow,
      strikethrough: strikethrough,
      height: height,
    ),
    fontType: PizzacornTextConfig.fonts.body,
    textAlign: textAlign,
    maxlines: maxlines,
    textOverflow: textOverflow,
    isUppercase: isUppercase,
  );
}

Widget TextButtonCustom(
  String texto, {
  double? fontSize,
  TextStyle? textStyle,
  bool shadow = false,
  bool strikethrough = false,
  Color? color,
  FontWeight? fontWeight,
  TextAlign textAlign = TextAlign.start,
  int maxlines = MAXLINES,
  TextOverflow textOverflow = TextOverflow.ellipsis,
  bool isUppercase = false,
}) {
  return _buildText(
    texto,
    styleButton(
      size: fontSize,
      fontWeight: fontWeight,
      color: color ?? COLOR_TEXT_BUTTONS,
      strikethrough: strikethrough,
    ).merge(textStyle),
    fontType: PizzacornTextConfig.fonts.button,
    textAlign: textAlign,
    maxlines: maxlines,
    textOverflow: textOverflow,
    isUppercase: isUppercase,
  );
}

Widget TextCaption(
  String texto, {
  double? fontSize,
  Color? color,
  bool shadow = false,
  bool strikethrough = false,
  FontWeight? fontWeight,
  TextAlign textAlign = TextAlign.start,
  int maxlines = MAXLINES,
  TextOverflow textOverflow = TextOverflow.ellipsis,
  bool isUppercase = false,
}) {
  return _buildText(
    texto,
    styleCaption(
      size: fontSize,
      fontWeight: fontWeight,
      color: color ?? COLOR_SUBTEXT,
      strikethrough: strikethrough,
    ),
    fontType: PizzacornTextConfig.fonts.caption,
    textAlign: textAlign,
    maxlines: maxlines,
    textOverflow: textOverflow,
    isUppercase: isUppercase,
  );
}

Widget TextSmall(
  String texto, {
  double? fontSize,
  Color? color,
  bool shadow = false,
  bool strikethrough = false,
  FontWeight? fontWeight,
  TextAlign textAlign = TextAlign.start,
  int maxlines = MAXLINES,
  TextOverflow textOverflow = TextOverflow.ellipsis,
  bool isUppercase = false,
}) {
  return _buildText(
    texto,
    styleSmall(
      size: fontSize,
      fontWeight: fontWeight,
      color: color,
      strikethrough: strikethrough,
    ),
    fontType: PizzacornTextConfig.fonts.small,
    textAlign: textAlign,
    maxlines: maxlines,
    textOverflow: textOverflow,
    isUppercase: isUppercase,
  );
}

Widget TextCustom(
  String texto, {
  double? fontSize,
  bool shadow = false,
  bool strikethrough = false,
  Color? color,
  FontWeight? fontWeight,
  TextAlign textAlign = TextAlign.start,
  int maxlines = MAXLINES,
  TextOverflow textOverflow = TextOverflow.ellipsis,
  double espacioLetras = 0,
  double height = 1,
  bool isUppercase = false,
}) {
  return _buildText(
    texto,
    getStyle(
      fontType: PizzacornFontType.primary,
      size: fontSize ?? TEXT_BUTTON_SIZE,
      weight: fontWeight ?? WEIGHT_BOLD,
      color: color ?? COLOR_TEXT,
      letterspacing: espacioLetras,
      shadow: shadow,
      strikethrough: strikethrough,
      height: height,
    ),
    fontType: PizzacornFontType.primary,
    textAlign: textAlign,
    maxlines: maxlines,
    textOverflow: textOverflow,
    isUppercase: isUppercase,
  );
}
