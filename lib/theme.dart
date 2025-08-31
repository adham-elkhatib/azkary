import "package:flutter/material.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static MaterialScheme lightScheme() {
    return const MaterialScheme(
      brightness: Brightness.light,
      primary: Color(4284297148),
      surfaceTint: Color(4285284811),
      onPrimary: Color(4294967295),
      primaryContainer: Color(4286798307),
      onPrimaryContainer: Color(4294967295),
      secondary: Color(4284961684),
      onSecondary: Color(4294967295),
      secondaryContainer: Color(4291342842),
      onSecondaryContainer: Color(4281738081),
      tertiary: Color(4285748090),
      onTertiary: Color(4294967295),
      tertiaryContainer: Color(4294628351),
      onTertiaryContainer: Color(4284037985),
      error: Color(4290386458),
      onError: Color(4294967295),
      errorContainer: Color(4294957782),
      onErrorContainer: Color(4282449922),
      background: Color(4294899711),
      onBackground: Color(4280097315),
      surface: Color(4294899711),
      onSurface: Color(4280097315),
      surfaceVariant: Color(4293451762),
      onSurfaceVariant: Color(4282991699),
      outline: Color(4286280837),
      outlineVariant: Color(4291544022),
      shadow: Color(4278190080),
      scrim: Color(4278190080),
      inverseSurface: Color(4281478968),
      inverseOnSurface: Color(4294307578),
      inversePrimary: Color(4291869951),
      primaryFixed: Color(4293516799),
      onPrimaryFixed: Color(4280483932),
      primaryFixedDim: Color(4291869951),
      onPrimaryFixedVariant: Color(4283703986),
      secondaryFixed: Color(4293582335),
      onSecondaryFixed: Color(4280421453),
      secondaryFixedDim: Color(4291935487),
      onSecondaryFixedVariant: Color(4283382651),
      tertiaryFixed: Color(4294694911),
      onTertiaryFixed: Color(4281012275),
      tertiaryFixedDim: Color(4292917991),
      onTertiaryFixedVariant: Color(4284103777),
      surfaceDim: Color(4292794596),
      surfaceBright: Color(4294899711),
      surfaceContainerLowest: Color(4294967295),
      surfaceContainerLow: Color(4294504957),
      surfaceContainer: Color(4294110200),
      surfaceContainerHigh: Color(4293781234),
      surfaceContainerHighest: Color(4293386476),
    );
  }

  ThemeData light() {
    return theme(lightScheme().toColorScheme());
  }

  static MaterialScheme lightMediumContrastScheme() {
    return const MaterialScheme(
      brightness: Brightness.light,
      primary: Color(4283440046),
      surfaceTint: Color(4285284811),
      onPrimary: Color(4294967295),
      primaryContainer: Color(4286798307),
      onPrimaryContainer: Color(4294967295),
      secondary: Color(4283119479),
      onSecondary: Color(4294967295),
      secondaryContainer: Color(4286474668),
      onSecondaryContainer: Color(4294967295),
      tertiary: Color(4283775069),
      onTertiary: Color(4294967295),
      tertiaryContainer: Color(4287261073),
      onTertiaryContainer: Color(4294967295),
      error: Color(4287365129),
      onError: Color(4294967295),
      errorContainer: Color(4292490286),
      onErrorContainer: Color(4294967295),
      background: Color(4294899711),
      onBackground: Color(4280097315),
      surface: Color(4294899711),
      onSurface: Color(4280097315),
      surfaceVariant: Color(4293451762),
      onSurfaceVariant: Color(4282728527),
      outline: Color(4284636268),
      outlineVariant: Color(4286478473),
      shadow: Color(4278190080),
      scrim: Color(4278190080),
      inverseSurface: Color(4281478968),
      inverseOnSurface: Color(4294307578),
      inversePrimary: Color(4291869951),
      primaryFixed: Color(4286798307),
      onPrimaryFixed: Color(4294967295),
      primaryFixedDim: Color(4285152968),
      onPrimaryFixedVariant: Color(4294967295),
      secondaryFixed: Color(4286474668),
      onSecondaryFixed: Color(4294967295),
      secondaryFixedDim: Color(4284764562),
      onSecondaryFixedVariant: Color(4294967295),
      tertiaryFixed: Color(4287261073),
      onTertiaryFixed: Color(4294967295),
      tertiaryFixedDim: Color(4285550968),
      onTertiaryFixedVariant: Color(4294967295),
      surfaceDim: Color(4292794596),
      surfaceBright: Color(4294899711),
      surfaceContainerLowest: Color(4294967295),
      surfaceContainerLow: Color(4294504957),
      surfaceContainer: Color(4294110200),
      surfaceContainerHigh: Color(4293781234),
      surfaceContainerHighest: Color(4293386476),
    );
  }

  ThemeData lightMediumContrast() {
    return theme(lightMediumContrastScheme().toColorScheme());
  }

  static MaterialScheme lightHighContrastScheme() {
    return const MaterialScheme(
      brightness: Brightness.light,
      primary: Color(4281008237),
      surfaceTint: Color(4285284811),
      onPrimary: Color(4294967295),
      primaryContainer: Color(4283440046),
      onPrimaryContainer: Color(4294967295),
      secondary: Color(4280882260),
      onSecondary: Color(4294967295),
      secondaryContainer: Color(4283119479),
      onSecondaryContainer: Color(4294967295),
      tertiary: Color(4281472826),
      onTertiary: Color(4294967295),
      tertiaryContainer: Color(4283775069),
      onTertiaryContainer: Color(4294967295),
      error: Color(4283301890),
      onError: Color(4294967295),
      errorContainer: Color(4287365129),
      onErrorContainer: Color(4294967295),
      background: Color(4294899711),
      onBackground: Color(4280097315),
      surface: Color(4294899711),
      onSurface: Color(4278190080),
      surfaceVariant: Color(4293451762),
      onSurfaceVariant: Color(4280689199),
      outline: Color(4282728527),
      outlineVariant: Color(4282728527),
      shadow: Color(4278190080),
      scrim: Color(4278190080),
      inverseSurface: Color(4281478968),
      inverseOnSurface: Color(4294967295),
      inversePrimary: Color(4294109439),
      primaryFixed: Color(4283440046),
      onPrimaryFixed: Color(4294967295),
      primaryFixedDim: Color(4281794695),
      onPrimaryFixedVariant: Color(4294967295),
      secondaryFixed: Color(4283119479),
      onSecondaryFixed: Color(4294967295),
      secondaryFixedDim: Color(4281606239),
      onSecondaryFixedVariant: Color(4294967295),
      tertiaryFixed: Color(4283775069),
      onTertiaryFixed: Color(4294967295),
      tertiaryFixedDim: Color(4282262085),
      onTertiaryFixedVariant: Color(4294967295),
      surfaceDim: Color(4292794596),
      surfaceBright: Color(4294899711),
      surfaceContainerLowest: Color(4294967295),
      surfaceContainerLow: Color(4294504957),
      surfaceContainer: Color(4294110200),
      surfaceContainerHigh: Color(4293781234),
      surfaceContainerHighest: Color(4293386476),
    );
  }

  ThemeData lightHighContrast() {
    return theme(lightHighContrastScheme().toColorScheme());
  }

  static MaterialScheme darkScheme() {
    return const MaterialScheme(
      brightness: Brightness.dark,
      primary: Color(4291869951),
      surfaceTint: Color(4291869951),
      onPrimary: Color(4282122385),
      primaryContainer: Color(4286206170),
      onPrimaryContainer: Color(4294967295),
      secondary: Color(4292857855),
      onSecondary: Color(4281869411),
      secondaryContainer: Color(4290290409),
      onSecondaryContainer: Color(4280882260),
      tertiary: Color(4294967295),
      onTertiary: Color(4282525257),
      tertiaryContainer: Color(4293904373),
      onTertiaryContainer: Color(4283577433),
      error: Color(4294948011),
      onError: Color(4285071365),
      errorContainer: Color(4287823882),
      onErrorContainer: Color(4294957782),
      background: Color(4279570970),
      onBackground: Color(4293386476),
      surface: Color(4279570970),
      onSurface: Color(4293386476),
      surfaceVariant: Color(4282991699),
      onSurfaceVariant: Color(4291544022),
      outline: Color(4287991455),
      outlineVariant: Color(4282991699),
      shadow: Color(4278190080),
      scrim: Color(4278190080),
      inverseSurface: Color(4293386476),
      inverseOnSurface: Color(4281478968),
      inversePrimary: Color(4285284811),
      primaryFixed: Color(4293516799),
      onPrimaryFixed: Color(4280483932),
      primaryFixedDim: Color(4291869951),
      onPrimaryFixedVariant: Color(4283703986),
      secondaryFixed: Color(4293582335),
      onSecondaryFixed: Color(4280421453),
      secondaryFixedDim: Color(4291935487),
      onSecondaryFixedVariant: Color(4283382651),
      tertiaryFixed: Color(4294694911),
      onTertiaryFixed: Color(4281012275),
      tertiaryFixedDim: Color(4292917991),
      onTertiaryFixedVariant: Color(4284103777),
      surfaceDim: Color(4279570970),
      surfaceBright: Color(4282071105),
      surfaceContainerLowest: Color(4279176469),
      surfaceContainerLow: Color(4280097315),
      surfaceContainer: Color(4280360487),
      surfaceContainerHigh: Color(4281084209),
      surfaceContainerHighest: Color(4281807676),
    );
  }

  ThemeData dark() {
    return theme(darkScheme().toColorScheme());
  }

  static MaterialScheme darkMediumContrastScheme() {
    return const MaterialScheme(
      brightness: Brightness.dark,
      primary: Color(4292133375),
      surfaceTint: Color(4291869951),
      onPrimary: Color(4280090702),
      primaryContainer: Color(4288706815),
      onPrimaryContainer: Color(4278190080),
      secondary: Color(4292857855),
      onSecondary: Color(4280816466),
      secondaryContainer: Color(4290290409),
      onSecondaryContainer: Color(4278190080),
      tertiary: Color(4294967295),
      onTertiary: Color(4282525257),
      tertiaryContainer: Color(4293904373),
      onTertiaryContainer: Color(4281275447),
      error: Color(4294949553),
      onError: Color(4281794561),
      errorContainer: Color(4294923337),
      onErrorContainer: Color(4278190080),
      background: Color(4279570970),
      onBackground: Color(4293386476),
      surface: Color(4279570970),
      onSurface: Color(4294965759),
      surfaceVariant: Color(4282991699),
      onSurfaceVariant: Color(4291872730),
      outline: Color(4289175730),
      outlineVariant: Color(4287070353),
      shadow: Color(4278190080),
      scrim: Color(4278190080),
      inverseSurface: Color(4293386476),
      inverseOnSurface: Color(4281084209),
      inversePrimary: Color(4283770035),
      primaryFixed: Color(4293516799),
      onPrimaryFixed: Color(4279697473),
      primaryFixedDim: Color(4291869951),
      onPrimaryFixedVariant: Color(4282581151),
      secondaryFixed: Color(4293582335),
      onSecondaryFixed: Color(4279697473),
      secondaryFixedDim: Color(4291935487),
      onSecondaryFixedVariant: Color(4282198633),
      tertiaryFixed: Color(4294694911),
      onTertiaryFixed: Color(4280223016),
      tertiaryFixedDim: Color(4292917991),
      onTertiaryFixedVariant: Color(4282919760),
      surfaceDim: Color(4279570970),
      surfaceBright: Color(4282071105),
      surfaceContainerLowest: Color(4279176469),
      surfaceContainerLow: Color(4280097315),
      surfaceContainer: Color(4280360487),
      surfaceContainerHigh: Color(4281084209),
      surfaceContainerHighest: Color(4281807676),
    );
  }

  ThemeData darkMediumContrast() {
    return theme(darkMediumContrastScheme().toColorScheme());
  }

  static MaterialScheme darkHighContrastScheme() {
    return const MaterialScheme(
      brightness: Brightness.dark,
      primary: Color(4294965759),
      surfaceTint: Color(4291869951),
      onPrimary: Color(4278190080),
      primaryContainer: Color(4292133375),
      onPrimaryContainer: Color(4278190080),
      secondary: Color(4294965759),
      onSecondary: Color(4278190080),
      secondaryContainer: Color(4292198911),
      onSecondaryContainer: Color(4278190080),
      tertiary: Color(4294967295),
      onTertiary: Color(4278190080),
      tertiaryContainer: Color(4293904373),
      onTertiaryContainer: Color(4278190080),
      error: Color(4294965753),
      onError: Color(4278190080),
      errorContainer: Color(4294949553),
      onErrorContainer: Color(4278190080),
      background: Color(4279570970),
      onBackground: Color(4293386476),
      surface: Color(4279570970),
      onSurface: Color(4294967295),
      surfaceVariant: Color(4282991699),
      onSurfaceVariant: Color(4294965759),
      outline: Color(4291872730),
      outlineVariant: Color(4291872730),
      shadow: Color(4278190080),
      scrim: Color(4278190080),
      inverseSurface: Color(4293386476),
      inverseOnSurface: Color(4278190080),
      inversePrimary: Color(4281598080),
      primaryFixed: Color(4293780223),
      onPrimaryFixed: Color(4278190080),
      primaryFixedDim: Color(4292133375),
      onPrimaryFixedVariant: Color(4280090702),
      secondaryFixed: Color(4293780223),
      onSecondaryFixed: Color(4278190080),
      secondaryFixedDim: Color(4292198911),
      onSecondaryFixedVariant: Color(4280091720),
      tertiaryFixed: Color(4294761983),
      onTertiaryFixed: Color(4278190080),
      tertiaryFixedDim: Color(4293246699),
      onTertiaryFixedVariant: Color(4280617517),
      surfaceDim: Color(4279570970),
      surfaceBright: Color(4282071105),
      surfaceContainerLowest: Color(4279176469),
      surfaceContainerLow: Color(4280097315),
      surfaceContainer: Color(4280360487),
      surfaceContainerHigh: Color(4281084209),
      surfaceContainerHighest: Color(4281807676),
    );
  }

  ThemeData darkHighContrast() {
    return theme(darkHighContrastScheme().toColorScheme());
  }


  ThemeData theme(ColorScheme colorScheme) => ThemeData(
     useMaterial3: true,
     brightness: colorScheme.brightness,
     colorScheme: colorScheme,
     textTheme: textTheme.apply(
       bodyColor: colorScheme.onSurface,
       displayColor: colorScheme.onSurface,
     ),
     scaffoldBackgroundColor: colorScheme.background,
     canvasColor: colorScheme.surface,
  );


  List<ExtendedColor> get extendedColors => [
  ];
}

class MaterialScheme {
  const MaterialScheme({
    required this.brightness,
    required this.primary, 
    required this.surfaceTint, 
    required this.onPrimary, 
    required this.primaryContainer, 
    required this.onPrimaryContainer, 
    required this.secondary, 
    required this.onSecondary, 
    required this.secondaryContainer, 
    required this.onSecondaryContainer, 
    required this.tertiary, 
    required this.onTertiary, 
    required this.tertiaryContainer, 
    required this.onTertiaryContainer, 
    required this.error, 
    required this.onError, 
    required this.errorContainer, 
    required this.onErrorContainer, 
    required this.background, 
    required this.onBackground, 
    required this.surface, 
    required this.onSurface, 
    required this.surfaceVariant, 
    required this.onSurfaceVariant, 
    required this.outline, 
    required this.outlineVariant, 
    required this.shadow, 
    required this.scrim, 
    required this.inverseSurface, 
    required this.inverseOnSurface, 
    required this.inversePrimary, 
    required this.primaryFixed, 
    required this.onPrimaryFixed, 
    required this.primaryFixedDim, 
    required this.onPrimaryFixedVariant, 
    required this.secondaryFixed, 
    required this.onSecondaryFixed, 
    required this.secondaryFixedDim, 
    required this.onSecondaryFixedVariant, 
    required this.tertiaryFixed, 
    required this.onTertiaryFixed, 
    required this.tertiaryFixedDim, 
    required this.onTertiaryFixedVariant, 
    required this.surfaceDim, 
    required this.surfaceBright, 
    required this.surfaceContainerLowest, 
    required this.surfaceContainerLow, 
    required this.surfaceContainer, 
    required this.surfaceContainerHigh, 
    required this.surfaceContainerHighest, 
  });

  final Brightness brightness;
  final Color primary;
  final Color surfaceTint;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color secondary;
  final Color onSecondary;
  final Color secondaryContainer;
  final Color onSecondaryContainer;
  final Color tertiary;
  final Color onTertiary;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;
  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color onErrorContainer;
  final Color background;
  final Color onBackground;
  final Color surface;
  final Color onSurface;
  final Color surfaceVariant;
  final Color onSurfaceVariant;
  final Color outline;
  final Color outlineVariant;
  final Color shadow;
  final Color scrim;
  final Color inverseSurface;
  final Color inverseOnSurface;
  final Color inversePrimary;
  final Color primaryFixed;
  final Color onPrimaryFixed;
  final Color primaryFixedDim;
  final Color onPrimaryFixedVariant;
  final Color secondaryFixed;
  final Color onSecondaryFixed;
  final Color secondaryFixedDim;
  final Color onSecondaryFixedVariant;
  final Color tertiaryFixed;
  final Color onTertiaryFixed;
  final Color tertiaryFixedDim;
  final Color onTertiaryFixedVariant;
  final Color surfaceDim;
  final Color surfaceBright;
  final Color surfaceContainerLowest;
  final Color surfaceContainerLow;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;
}

extension MaterialSchemeUtils on MaterialScheme {
  ColorScheme toColorScheme() {
    return ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: primaryContainer,
      onPrimaryContainer: onPrimaryContainer,
      secondary: secondary,
      onSecondary: onSecondary,
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: onSecondaryContainer,
      tertiary: tertiary,
      onTertiary: onTertiary,
      tertiaryContainer: tertiaryContainer,
      onTertiaryContainer: onTertiaryContainer,
      error: error,
      onError: onError,
      errorContainer: errorContainer,
      onErrorContainer: onErrorContainer,
      background: background,
      onBackground: onBackground,
      surface: surface,
      onSurface: onSurface,
      surfaceVariant: surfaceVariant,
      onSurfaceVariant: onSurfaceVariant,
      outline: outline,
      outlineVariant: outlineVariant,
      shadow: shadow,
      scrim: scrim,
      inverseSurface: inverseSurface,
      onInverseSurface: inverseOnSurface,
      inversePrimary: inversePrimary,
    );
  }
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
