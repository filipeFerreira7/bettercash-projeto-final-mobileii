import 'package:carteira_core/carteira_core.dart';
import '../../common/viewmodel/base_view_model.dart';

/// ViewModel for the Lançamentos Scene managing transaction listings, filters,
/// month selection, search queries and date grouping.
class LancamentosViewModel extends BaseViewModel {
  LancamentosViewModel({
    required this.transactionRepository,
    String initialMonth = '2026-09',
  })  : _selectedMonthKey = initialMonth;

  final TransactionRepository transactionRepository;

  String _selectedMonthKey;
  String _searchQuery = '';
  String _selectedSegment = 'Todos';
  TransactionType? _selectedType;
  int _currentTabIndex = 1; // Default 'Lançamentos' tab

  final List<String> _months = const ['JUL', 'AGO', 'SET', 'OUT'];
  int _selectedMonthIndex = 2; // Default 'SET'

  List<Transaction> _transactions = [];

  // Getters
  TransactionRepository get repository => transactionRepository;
  String get selectedMonthKey => _selectedMonthKey;
  String get searchQuery => _searchQuery;
  String get selectedSegment => _selectedSegment;
  TransactionType? get selectedType => _selectedType;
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

  /// Groups transactions by date header string (e.g. "DOMINGO, 27 DE SETEMBRO").
  Map<String, List<Transaction>> get groupedTransactions {
    final Map<String, List<Transaction>> map = {};
    for (final tx in _transactions) {
      final headerKey = AppDateFormat.formatWeekdayAndDate(tx.date);
      map.putIfAbsent(headerKey, () => []).add(tx);
    }
    return map;
  }

  /// Fetches transactions from repository with active filters.
  Future<void> loadData() async {
    setLoading(true);
    clearError();

    final filter = TransactionFilter(
      month: _selectedMonthKey,
      type: _selectedType,
      query: _searchQuery.isNotEmpty ? _searchQuery : null,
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

  /// Sets search text query.
  void setSearchQuery(String query) {
    _searchQuery = query;
    loadData();
  }

  /// Changes segment filter (Todos, Receita, Despesa, Transf.).
  void selectSegment(String segment) {
    _selectedSegment = segment;
    _selectedType = switch (segment) {
      'Receita' => TransactionType.income,
      'Despesa' => TransactionType.expense,
      'Transf.' => TransactionType.transfer,
      _ => null,
    };
    notifyListeners();
    loadData();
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
