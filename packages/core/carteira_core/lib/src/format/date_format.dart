import 'package:intl/intl.dart';

abstract final class AppDateFormat {
  static const _weekdays = [
    'SEGUNDA-FEIRA',
    'TERÇA-FEIRA',
    'QUARTA-FEIRA',
    'QUINTA-FEIRA',
    'SEXTA-FEIRA',
    'SÁBADO',
    'DOMINGO',
  ];

  static const _months = [
    'JANEIRO',
    'FEVEREIRO',
    'MARÇO',
    'ABRIL',
    'MAIO',
    'JUNHO',
    'JULHO',
    'AGOSTO',
    'SETEMBRO',
    'OUTUBRO',
    'NOVEMBRO',
    'DEZEMBRO',
  ];

  /// Formats date to "DOMINGO, 27 DE SETEMBRO" without requiring intl locale data initialization.
  static String formatWeekdayAndDate(DateTime dt) {
    final weekday = _weekdays[dt.weekday - 1];
    final month = _months[dt.month - 1];
    return '$weekday, ${dt.day} DE $month';
  }

  static String formatFull(DateTime dt) {
    try {
      return DateFormat("d 'de' MMMM 'de' yyyy", 'pt_BR').format(dt);
    } catch (_) {
      return '${dt.day} de ${_months[dt.month - 1].toLowerCase()} de ${dt.year}';
    }
  }

  static String formatMonthKey(DateTime dt) =>
      '${dt.year}-${dt.month.toString().padLeft(2, '0')}';
}
