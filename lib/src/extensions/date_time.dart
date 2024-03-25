import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

extension DateTimeX on DateTime {
  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).bb // 66
  /// ```
  String get bb {
    return '${int.parse(DateFormat('yyyy').format(this)) + 543}'.substring(2);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).bbbb // 2566
  /// ```
  String get bbbb {
    return '${int.parse(DateFormat('yyyy').format(this)) + 543}';
  }

  /// Example:
  /// ```dart
  /// DateTime.parse('2023-01-01 12:30:25').HHmm // 12:30
  /// ```
  String get HHmm {
    return intl.DateFormat('HH:mm').format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime.parse('2023-01-01 12:30:25').HHmmss() // 12:30:25
  /// ```
  String get HHmmss {
    return intl.DateFormat('HH:mm:ss').format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).format() // 1 Jun 2023
  /// DateTime.parse('2023-01-01 12:30:00').format(pattern: 'HH:mm d MMM yy') // 12:30 1 Jun 2023
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).format(context: context) // 1 ม.ค. 2023
  /// DateTime.parse('2023-01-01 12:30:00').format(context: context, pattern: 'HH:mm d MMM yy') // 12:30 1 ม.ค. 2023
  ///
  /// context.locale == 'ja_JP'
  /// DateTime(2023, 01, 01).format(context: context) // 1 1月 2023
  /// DateTime.parse('2023-01-01 12:30:00').format(context: context, pattern: 'HH:mm d MMM yy') // 12:30 1 1月 2023
  /// ```
  String format({
    BuildContext? context,
    String format = 'd MMM yyyy',
  }) {
    return intl.DateFormat(format, context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).dMMMyy() // 1 Jun 23
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).dMMMyy(context: context) // 1 ม.ค. 66
  /// ```
  String dMMMyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final d = DateFormat('d', context.locale.toString()).format(this);
      final MMM = DateFormat('MMM', context.locale.toString()).format(this);
      return '$d $MMM $bb';
    }

    return DateFormat('d MMM yy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).dMMMyyyy() // 1 Jun 2023
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).dMMMyyyy(context: context) // 1 ม.ค. 2566
  /// ```
  String dMMMyyyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final d = DateFormat('d', context.locale.toString()).format(this);
      final MMM = DateFormat('MMM', context.locale.toString()).format(this);
      return '$d $MMM $bbbb';
    }

    return DateFormat('d MMM yyyy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).dMMMMyy() // 1 January 23
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).dMMMMyy(context: context) // 1 มกราคม 66
  /// ```
  String dMMMMyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final d = DateFormat('d', context.locale.toString()).format(this);
      final MMMM = DateFormat('MMMM', context.locale.toString()).format(this);
      return '$d $MMMM $bb';
    }

    return DateFormat('d MMMM yy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).dMMMMyyyy() // 1 January 2023
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).dMMMMyyyy(context: context) // 1 มกราคม 2566
  /// ```
  String dMMMMyyyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final d = DateFormat('d', context.locale.toString()).format(this);
      final MMMM = DateFormat('MMMM', context.locale.toString()).format(this);
      return '$d $MMMM $bbbb';
    }

    return DateFormat('d MMMM yyyy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).MMMyy() // Jun 23
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).MMMyy(context: context) // ม.ค. 66
  /// ```
  String MMMyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final MMM = DateFormat('MMM', context.locale.toString()).format(this);
      return '$MMM $bb';
    }

    return DateFormat('MMM yy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).MMMyyyy() // Jun 2023
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).MMMyyyy(context: context) // ม.ค. 2566
  /// ```
  String MMMyyyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final MMM = DateFormat('MMM', context.locale.toString()).format(this);
      return '$MMM $bbbb';
    }

    return DateFormat('MMM yyyy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).MMMMyy() // January 23
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).MMMMyy(context: context) // มกราคม 66
  /// ```
  String MMMMyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final MMMM = DateFormat('MMMM', context.locale.toString()).format(this);
      return '$MMMM $bb';
    }

    return DateFormat('MMMM yy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).MMMMyyyy() // January 2023
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).MMMMyyyy(context: context) // มกราคม 2566
  /// ```
  String MMMMyyyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final MMMM = DateFormat('MMMM', context.locale.toString()).format(this);
      return '$MMMM $bbbb';
    }

    return DateFormat('MMMM yyyy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).MMM() // Jun
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).MMM(context: context) // ม.ค.
  /// ```
  String MMM({
    BuildContext? context,
  }) {
    return DateFormat('MMM', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).MMMM() // January
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).MMMM(context: context) // มกราคม
  /// ```
  String MMMM({
    BuildContext? context,
  }) {
    return DateFormat('MMMM', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).EEEEdMMMyyyy() // Sunday 1 Jun 2023
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).EEEEdMMMyyyy(context: context) // อาทิตย์ 1 ม.ค. 2566
  /// ```
  String EEEEdMMMyyyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final EEEE = DateFormat('EEEE', context.locale.toString()).format(this);
      final d = DateFormat('d', context.locale.toString()).format(this);
      final MMM = DateFormat('MMM', context.locale.toString()).format(this);
      return '$EEEE $d $MMM $bbbb';
    }

    return DateFormat('EEEE d MMM yyyy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).EEEEdMMMyy() // Sunday 1 Jun 23
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).EEEEdMMMyy(context: context) // วันอาทิตย์ 1 ม.ค. 66
  /// ```
  String EEEEdMMMyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final EEEE = DateFormat('EEEE', context.locale.toString()).format(this);
      final d = DateFormat('d', context.locale.toString()).format(this);
      final MMM = DateFormat('MMM', context.locale.toString()).format(this);
      return '$EEEE $d $MMM $bb';
    }

    return DateFormat('EEEE d MMM yy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).EEdMMMyyyy() // Sun 1 Jun 2023
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).EEdMMMyyyy(context: context) // อา. 1 ม.ค. 2566
  /// ```
  String EEdMMMyyyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final EE = DateFormat('EE', context.locale.toString()).format(this);
      final d = DateFormat('d', context.locale.toString()).format(this);
      final MMM = DateFormat('MMM', context.locale.toString()).format(this);
      return '$EE $d $MMM $bbbb';
    }

    return DateFormat('EE d MMM yyyy', context?.locale.toString()).format(this);
  }

  /// Example:
  /// ```dart
  /// DateTime(2023, 01, 01).EEdMMMyy() // Sun 1 Jun 23
  ///
  /// context.locale == 'th_TH'
  /// DateTime(2023, 01, 01).EEdMMMyy(context: context) // อา. 1 ม.ค. 66
  /// ```
  String EEdMMMyy({
    BuildContext? context,
  }) {
    if (context != null && context.locale.countryCode == 'TH') {
      final EE = DateFormat('EE', context.locale.toString()).format(this);
      final d = DateFormat('d', context.locale.toString()).format(this);
      final MMM = DateFormat('MMM', context.locale.toString()).format(this);
      return '$EE $d $MMM $bb';
    }

    return DateFormat('EE d MMM yy', context?.locale.toString()).format(this);
  }
}

extension ListDateTimeX on List<DateTime> {
  /// Example:
  /// ```
  /// [DateTime(2023, 01, 01), DateTime(2023, 06, 01)].dMMMyy() // 1 Jun - 12 Aug 23
  /// [DateTime(2023, 01, 01), DateTime(2024, 01, 01)].dMMMyy() // 1 Jun 23 - 1 Jun 24
  ///
  /// [DateTime(2023, 01, 01), DateTime(2023, 06, 01), DateTime(2023, 08, 01)].dMMMyy() // invalid-dates
  ///
  /// context.locale == 'th_TH'
  /// [DateTime(2023, 01, 01), DateTime(2023, 06, 01)].dMMMyy(context: context) // 1 ม.ค. - 1 มิ.ย. 66
  ///
  /// context.locale == 'ja_JP'
  /// [DateTime(2023, 01, 01), DateTime(2023, 06, 01)].dMMMyy(context: context) // 1日 1月 - 1日 6月 23年
  /// ```
  String dMMMyy({
    BuildContext? context,
  }) {
    if (length != 2) return 'invalid-dates';

    final start = elementAt(0);
    final end = elementAt(1);

    final startDay = DateFormat('d', context?.locale.toString()).format(start);
    final startMonth = DateFormat('MMM', context?.locale.toString()).format(start);
    var startYear = DateFormat('y', context?.locale.toString()).format(start);

    final endDay = DateFormat('d', context?.locale.toString()).format(end);
    final endMonth = DateFormat('MMM', context?.locale.toString()).format(end);
    var endYear = DateFormat('y', context?.locale.toString()).format(end);

    if (context != null && context.locale.countryCode == 'TH') {
      startYear = (int.parse(startYear) + 543).toString();
      endYear = (int.parse(endYear) + 543).toString();
    }

    startYear = startYear.substring(2);
    endYear = endYear.substring(2);

    if (start.year == end.year) {
      return '$startDay $startMonth - $endDay $endMonth $endYear';
    }

    return '$startDay $startMonth $startYear - $endDay $endMonth $endYear';
  }

  /// Example:
  /// ```
  /// [DateTime(2023, 01, 01), DateTime(2023, 06, 01)].dMMMyyyy() // 1 Jun - 12 Aug 2023
  /// [DateTime(2023, 01, 01), DateTime(2024, 01, 01)].dMMMyyyy() // 1 Jun 2023 - 1 Jun 2024
  ///
  /// [DateTime(2023, 01, 01), DateTime(2023, 06, 01), DateTime(2023, 08, 01)].dMMMyyyy() // invalid-dates
  ///
  /// context.locale == 'th_TH'
  /// [DateTime(2023, 01, 01), DateTime(2023, 06, 01)].dMMMyyyy(context: context) // 1 ม.ค. - 1 มิ.ย. 2566
  ///
  /// context.locale == 'ja_JP'
  /// [DateTime(2023, 01, 01), DateTime(2023, 06, 01)].dMMMyyyy(context: context) // 1日 1月 - 1日 6月 2023年
  /// ```
  String dMMMyyyy({
    BuildContext? context,
  }) {
    if (length != 2) return 'invalid-dates';

    final start = elementAt(0);
    final end = elementAt(1);

    final startDay = DateFormat('d', context?.locale.toString()).format(start);
    final startMonth = DateFormat('MMM', context?.locale.toString()).format(start);
    var startYear = DateFormat('y', context?.locale.toString()).format(start);

    final endDay = DateFormat('d', context?.locale.toString()).format(end);
    final endMonth = DateFormat('MMM', context?.locale.toString()).format(end);
    var endYear = DateFormat('y', context?.locale.toString()).format(end);

    if (context != null && context.locale.countryCode == 'TH') {
      startYear = (int.parse(startYear) + 543).toString();
      endYear = (int.parse(endYear) + 543).toString();
    }

    if (start.year == end.year) {
      return '$startDay $startMonth - $endDay $endMonth $endYear';
    }

    return '$startDay $startMonth $startYear - $endDay $endMonth $endYear';
  }
}
