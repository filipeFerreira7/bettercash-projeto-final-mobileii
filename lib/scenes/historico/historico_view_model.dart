import 'package:carteira_core/carteira_core.dart';
import '../../common/viewmodel/base_view_model.dart';

/// ViewModel for the Histórico Scene managing period history and date range queries.
class HistoricoViewModel extends BaseViewModel {
  HistoricoViewModel({
    required this.transactionRepository,
    String initialMonth = '2026-09',
  })  : _selectedMonthKey = initialMonth;

  final TransactionRepository transactionRepository;

  String _selectedMonthKey;
  int _currentTabIndex = 2; // Default 'Histórico' tab

  final List<String> _months = const ['JUL', 'AGO', 'SET', 'OUT'];
  int _selectedMonthIndex = 2; // Default 'SET'

  List<Transaction> _transactions = [];

  // Getters
  TransactionRepository get repository => transactionRepository;
  String get selectedMonthKey => _selectedMonthKey;
  int get currentTabIndex => _currentTabIndex;
  List<Transaction> get transactions => _transactions;
  List<String> get months => _months;
  int get selectedMonthIndex => _selectedMonthIndex;

  String get monthLabel {
    return switch (_selectedMonthKey) {
      '2026-07' => 'Julho de 2026',
      '2026-08' => 'Agosto de 2026',
      '2026-09' => 'Setembro de 2026',
      '2026-10' => 'Outubro de 2026',
      _ => 'Setembro de 2026',
    };
  }

  String get dateRangeLabel {
    return switch (_selectedMonthKey) {
      '2026-07' => '1 a 31 de julho',
      '2026-08' => '1 a 31 de agosto',
      '2026-09' => '1 a 30 de setembro',
      '2026-10' => '1 a 31 de outubro',
      _ => '1 a 30 de setembro',
    };
  }

  String get dateRangeSubtitle {
    return switch (_selectedMonthKey) {
      '2026-07' => 'Início: quarta-feira, 1 de julho',
      '2026-08' => 'Início: sábado, 1 de agosto',
      '2026-09' => 'Início: terça-feira, 1 de setembro',
      '2026-10' => 'Início: quinta-feira, 1 de outubro',
      _ => 'Início: terça-feira, 1 de setembro',
    };
  }

  /// Groups transactions by date header string (e.g. "DOMINGO, 6 DE SETEMBRO").
  Map<String, List<Transaction>> get groupedTransactions {
    final Map<String, List<Transaction>> map = {};
    for (final tx in _transactions) {
      final headerKey = AppDateFormat.formatWeekdayAndDate(tx.date);
      map.putIfAbsent(headerKey, () => []).add(tx);
    }
    return map;
  }

  /// Fetches history transactions from repository.
  Future<void> loadData() async {
    setLoading(true);
    clearError();

    final filter = TransactionFilter(
      month: _selectedMonthKey,
      page: 1,
      pageSize: 100,
    );

    final result = await transactionRepository.list(filter);

    result.when(
      ok: (page) {
        _transactions = page.items;
        setLoading(false);
      },
      failure: (error) {
        setError(error.message);
        setLoading(false);
      },
    );
  }

  /// Changes month chip index.
  Future<void> selectMonthIndex(int index) async {
    if (index < 0 || index >= _months.length) return;
    _selectedMonthIndex = index;

    _selectedMonthKey = switch (index) {
      0 => '2026-07',
      1 => '2026-08',
      2 => '2026-09',
      3 => '2026-10',
      _ => '2026-09',
    };

    notifyListeners();
    await loadData();
  }

  /// Updates active tab index.
  void setTabIndex(int index) {
    if (_currentTabIndex != index) {
      _currentTabIndex = index;
      notifyListeners();
    }
  }
}
