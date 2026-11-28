import 'package:carteira_core/carteira_core.dart';
import '../../common/viewmodel/base_view_model.dart';

/// ViewModel for the Novo Lançamento Scene managing form fields, validation
/// and persistence into the Mock API.
class NovoLancamentoViewModel extends BaseViewModel {
  NovoLancamentoViewModel({
    required this.transactionRepository,
  });

  final TransactionRepository transactionRepository;

  TransactionType _selectedType = TransactionType.expense;
  String _selectedSegment = 'Despesa';
  double _amount = 306.70;
  String _description = 'Mercado Pão de Açúcar';
  String _category = 'Alimentação';
  DateTime _date = DateTime(2026, 9, 27, 14, 32);
  String _account = 'Nubank';
  String _toAccount = 'Itaú';
  bool _isPaid = true;
  String _note = '';
  final String _repeatRule = 'Não repetir';

  final List<String> categories = const [
    'Alimentação',
    'Moradia',
    'Transporte',
    'Saúde',
    'Educação',
    'Lazer',
    'Salário',
    'Outros',
  ];

  final List<String> accounts = const [
    'Nubank',
    'Itaú',
    'Carteira',
  ];

  // Getters
  TransactionType get selectedType => _selectedType;
  String get selectedSegment => _selectedSegment;
  double get amount => _amount;
  String get description => _description;
  String get category => _category;
  DateTime get date => _date;
  String get account => _account;
  String get toAccount => _toAccount;
  bool get isPaid => _isPaid;
  String get note => _note;
  String get repeatRule => _repeatRule;

  void selectSegment(String segment) {
    _selectedSegment = segment;
    _selectedType = switch (segment) {
      'Receita' => TransactionType.income,
      'Despesa' => TransactionType.expense,
      'Transf.' => TransactionType.transfer,
      _ => TransactionType.expense,
    };
    notifyListeners();
  }

  void setAmount(double value) {
    _amount = value;
    notifyListeners();
  }

  void setDescription(String value) {
    _description = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _category = value;
    notifyListeners();
  }

  void setDate(DateTime value) {
    _date = value;
    notifyListeners();
  }

  void setAccount(String value) {
    _account = value;
    notifyListeners();
  }

  void setToAccount(String value) {
    _toAccount = value;
    notifyListeners();
  }

  void setIsPaid(bool value) {
    _isPaid = value;
    notifyListeners();
  }

  void setNote(String value) {
    _note = value;
    notifyListeners();
  }

  /// Persists new transaction into Mock API repository.
  Future<bool> saveTransaction() async {
    if (_amount <= 0) {
      setError('Informe um valor maior que zero.');
      return false;
    }

    if (_description.trim().isEmpty) {
      setError('Informe uma descrição para o lançamento.');
      return false;
    }

    setLoading(true);
    clearError();

    final newTransaction = switch (_selectedType) {
      TransactionType.income => Income(
          id: '',
          amount: _amount,
          description: _description.trim(),
          category: _category,
          date: _date,
          account: _account,
          note: _note.isNotEmpty ? _note : null,
        ),
      TransactionType.expense => Expense(
          id: '',
          amount: _amount,
          description: _description.trim(),
          category: _category,
          date: _date,
          account: _account,
          note: _note.isNotEmpty ? _note : null,
        ),
      TransactionType.transfer => Transfer(
          id: '',
          amount: _amount,
          description: _description.trim(),
          date: _date,
          account: _account,
          toAccount: _toAccount,
          category: _category,
          note: _note.isNotEmpty ? _note : null,
        ),
    };

    final result = await transactionRepository.create(newTransaction);

    return result.when(
      ok: (_) {
        setLoading(false);
        return true;
      },
      failure: (error) {
        setError(error.message);
        setLoading(false);
        return false;
      },
    );
  }
}
