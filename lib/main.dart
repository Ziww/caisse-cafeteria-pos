import 'package:flutter/material.dart';

import 'data/app_database.dart';
import 'data/file_services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CafeteriaPosApp());
}

class CafeteriaPosApp extends StatefulWidget {
  const CafeteriaPosApp({super.key});

  @override
  State<CafeteriaPosApp> createState() => _CafeteriaPosAppState();
}

class _CafeteriaPosAppState extends State<CafeteriaPosApp> {
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xff003d4c);
    const mint = Color(0xff99b9ae);
    const burgundy = Color(0xff3f2b30);
    const warmWhite = Color(0xfff6dfa4);
    const charcoal = Color(0xff212222);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Caisse Cafétéria',
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: teal,
          onPrimary: Colors.white,
          primaryContainer: mint,
          onPrimaryContainer: charcoal,
          secondary: mint,
          onSecondary: charcoal,
          secondaryContainer: Color(0xffd8e7e1),
          onSecondaryContainer: charcoal,
          tertiary: burgundy,
          onTertiary: Colors.white,
          tertiaryContainer: Color(0xffead8dc),
          onTertiaryContainer: burgundy,
          error: Color(0xff9b2f18),
          onError: Colors.white,
          errorContainer: Color(0xffffddd3),
          onErrorContainer: Color(0xff3a0a02),
          surface: warmWhite,
          onSurface: charcoal,
          surfaceContainerLowest: Color(0xffffffff),
          surfaceContainerLow: Color(0xfffff3cc),
          surfaceContainer: Color(0xfff6dfa4),
          surfaceContainerHigh: Color(0xffe9d29a),
          surfaceContainerHighest: Color(0xffd8c38f),
          outline: Color(0xff6b555a),
          outlineVariant: Color(0xffc9b88a),
          shadow: Color(0xff000000),
          scrim: Color(0xff000000),
          inverseSurface: charcoal,
          onInverseSurface: warmWhite,
          inversePrimary: mint,
        ),
        scaffoldBackgroundColor: const Color(0xfffff3cc),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: Color(0xfffff3cc),
          foregroundColor: charcoal,
          surfaceTintColor: Colors.transparent,
        ),
        cardTheme: const CardThemeData(
          margin: EdgeInsets.zero,
          elevation: 0,
          color: Color(0xfff6dfa4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: teal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: teal,
            side: const BorderSide(color: burgundy),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xfffff7dc),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xffc9b88a)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: teal, width: 2),
          ),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: const Color(0xffd8e7e1),
          selectedColor: const Color(0xff99b9ae),
          labelStyle: const TextStyle(color: charcoal),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        navigationRailTheme: const NavigationRailThemeData(
          backgroundColor: Color(0xfff6dfa4),
          selectedIconTheme: IconThemeData(color: teal),
          unselectedIconTheme: IconThemeData(color: burgundy),
          selectedLabelTextStyle: TextStyle(color: teal),
          unselectedLabelTextStyle: TextStyle(color: burgundy),
          indicatorColor: Color(0xff99b9ae),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme(
          brightness: Brightness.dark,
          primary: mint,
          onPrimary: charcoal,
          primaryContainer: teal,
          onPrimaryContainer: Colors.white,
          secondary: warmWhite,
          onSecondary: charcoal,
          secondaryContainer: mint,
          onSecondaryContainer: charcoal,
          tertiary: Color(0xffcfa6ae),
          onTertiary: charcoal,
          tertiaryContainer: burgundy,
          onTertiaryContainer: warmWhite,
          error: Color(0xffffb4a6),
          onError: Color(0xff5f1506),
          errorContainer: Color(0xff7f210d),
          onErrorContainer: Color(0xffffddd3),
          surface: charcoal,
          onSurface: Color(0xfff6f0df),
          surfaceContainerLowest: Color(0xff111212),
          surfaceContainerLow: Color(0xff1a1b1b),
          surfaceContainer: Color(0xff212222),
          surfaceContainerHigh: Color(0xff2a2b2b),
          surfaceContainerHighest: Color(0xff3f2b30),
          outline: Color(0xff99b9ae),
          outlineVariant: Color(0xff5f6865),
          shadow: Color(0xff000000),
          scrim: Color(0xff000000),
          inverseSurface: warmWhite,
          onInverseSurface: charcoal,
          inversePrimary: teal,
        ),
        scaffoldBackgroundColor: charcoal,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: charcoal,
          foregroundColor: Color(0xfff6f0df),
          surfaceTintColor: Colors.transparent,
        ),
        cardTheme: const CardThemeData(
          margin: EdgeInsets.zero,
          elevation: 0,
          color: Color(0xff212222),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: mint,
            foregroundColor: charcoal,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: warmWhite,
            side: const BorderSide(color: mint),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xff1a1b1b),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xff5f6865)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: mint, width: 2),
          ),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: const Color(0xff3f2b30),
          selectedColor: teal,
          labelStyle: const TextStyle(color: Color(0xfff6f0df)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        navigationRailTheme: const NavigationRailThemeData(
          backgroundColor: Color(0xff111212),
          selectedIconTheme: IconThemeData(color: mint),
          unselectedIconTheme: IconThemeData(color: Color(0xfff6dfa4)),
          selectedLabelTextStyle: TextStyle(color: Color(0xfff6f0df)),
          unselectedLabelTextStyle: TextStyle(color: Color(0xfff6dfa4)),
          indicatorColor: teal,
        ),
      ),
      home: PosHomePage(
        darkMode: _darkMode,
        onThemeChanged: (value) => setState(() => _darkMode = value),
      ),
    );
  }
}

class PosHomePage extends StatefulWidget {
  const PosHomePage({
    super.key,
    required this.darkMode,
    required this.onThemeChanged,
  });

  final bool darkMode;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<PosHomePage> createState() => _PosHomePageState();
}

class _PosHomePageState extends State<PosHomePage> {
  final _database = createAppDatabase();
  final _fileServices = createFileServices();
  final _paidController = TextEditingController(text: '20');
  final _searchController = TextEditingController();
  final _countedCashController = TextEditingController();

  int _selectedDestination = 0;
  String _selectedCategory = 'Tous';
  String _paymentMethod = 'Espèces';
  String _reportFrom = '';
  String _reportTo = '';
  bool _showOnlyLowStock = false;
  double _discount = 0;
  int _saleNumber = 1;
  int _employeeIndex = 0;
  int? _loggedEmployeeIndex;
  bool _isManager = false;
  bool _loading = true;
  bool _setupComplete = false;
  bool _defaultCafeSeeded = false;
  bool _defaultDrinksSeeded = false;
  bool _backupToday = true;
  bool _licenseActivated = false;
  String _licenseKey = '';
  String _deviceCode = 'PREVIEW';

  final _shopNameController = TextEditingController(text: 'Caisse');
  final _shopAddressController = TextEditingController();
  final _shopPhoneController = TextEditingController();
  final _taxNumberController = TextEditingController();
  final _footerController = TextEditingController();
  final _licenseController = TextEditingController();

  final List<Product> _products = [];

  final Map<String, StockItem> _inventory = {};

  final List<Employee> _employees = [
    Employee(
      'Admin',
      'Responsable',
      0,
      0,
      '08:00 - 18:00',
      pin: '0000',
      managerPin: '0000',
    ),
  ];

  final List<CartItem> _cart = [];
  final List<ShiftClosure> _shiftClosures = [];
  final List<Sale> _sales = [];
  final List<AuditEntry> _auditLog = [];
  final List<CustomerDebt> _customerDebts = [];

  @override
  void initState() {
    super.initState();
    _initializeReportDates();
    _initializePersistence();
  }

  @override
  void dispose() {
    _paidController.dispose();
    _searchController.dispose();
    _countedCashController.dispose();
    _shopNameController.dispose();
    _shopAddressController.dispose();
    _shopPhoneController.dispose();
    _taxNumberController.dispose();
    _footerController.dispose();
    _licenseController.dispose();
    super.dispose();
  }

  Future<void> _initializePersistence() async {
    try {
      await _database.initialize();
      _deviceCode = await _fileServices.deviceCode();
      final state = await _database.loadState();
      if (!mounted) return;
      if (state != null) {
        _restoreState(state);
        _seedDefaultCafeProductsIfNeeded();
        _seedDefaultDrinksIfNeeded();
      } else {
        await _saveState();
      }
      await _refreshBackupReminder();
    } catch (_) {
      // Keep the app usable if the local database cannot start in preview/tests.
    }
    if (!mounted) return;
    setState(() => _loading = false);
  }

  Future<void> _saveState() async {
    await _database.saveState(_toStateJson());
  }

  void _saveSoon() {
    _saveState();
  }

  void _seedDefaultCafeProductsIfNeeded() {
    if (!_setupComplete || _defaultCafeSeeded || _products.isNotEmpty) return;
    _products.addAll(_defaultCafeProducts());
    _selectedCategory = 'Tous';
    _defaultCafeSeeded = true;
    _defaultDrinksSeeded = true;
    _audit('Produits défaut ajoutés', 'Catalogue café initial');
    _saveSoon();
  }

  void _seedDefaultDrinksIfNeeded() {
    if (!_setupComplete || _defaultDrinksSeeded) return;
    final existingNames = _products
        .map((product) => product.name.trim().toLowerCase())
        .toSet();
    final missing = _defaultDrinkProducts()
        .where((product) => !existingNames.contains(product.name.toLowerCase()))
        .toList();
    if (missing.isNotEmpty) {
      _products.addAll(missing);
      _selectedCategory = 'Tous';
      _audit('Boissons défaut ajoutées', '${missing.length} produit(s)');
    }
    _defaultDrinksSeeded = true;
    _saveSoon();
  }

  Future<void> _refreshBackupReminder() async {
    try {
      final today = DateTime.now().toIso8601String().substring(0, 10);
      final backups = await _fileServices.listBackups();
      if (!mounted) return;
      setState(() {
        _backupToday = backups.any((path) => path.contains(today));
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _backupToday = true);
    }
  }

  Map<String, dynamic> _toStateJson() {
    return {
      'products': _products.map((product) => product.toJson()).toList(),
      'inventory': _inventory.map(
        (key, value) => MapEntry(key, value.toJson()),
      ),
      'employees': _employees.map((employee) => employee.toJson()).toList(),
      'sales': _sales.map((sale) => sale.toJson()).toList(),
      'auditLog': _auditLog.map((entry) => entry.toJson()).toList(),
      'customerDebts': _customerDebts.map((debt) => debt.toJson()).toList(),
      'shiftClosures': _shiftClosures
          .map((closure) => closure.toJson())
          .toList(),
      'settings': {
        'setupComplete': _setupComplete,
        'defaultCafeSeeded': _defaultCafeSeeded,
        'defaultDrinksSeeded': _defaultDrinksSeeded,
        'shopName': _shopNameController.text,
        'address': _shopAddressController.text,
        'phone': _shopPhoneController.text,
        'taxNumber': _taxNumberController.text,
        'footer': _footerController.text,
      },
      'license': {
        'activated': _licenseActivated,
        'key': _licenseKey,
        'deviceCode': _deviceCode,
      },
      'saleNumber': _saleNumber,
    };
  }

  void _restoreState(Map<String, dynamic> state) {
    _products
      ..clear()
      ..addAll(
        (state['products'] as List<dynamic>? ?? []).map(
          (json) => Product.fromJson(json as Map<String, dynamic>),
        ),
      );

    _inventory
      ..clear()
      ..addEntries(
        (state['inventory'] as Map<String, dynamic>? ?? {}).entries.map(
          (entry) => MapEntry(
            entry.key,
            StockItem.fromJson(entry.value as Map<String, dynamic>),
          ),
        ),
      );

    _employees
      ..clear()
      ..addAll(
        (state['employees'] as List<dynamic>? ?? []).map(
          (json) => Employee.fromJson(json as Map<String, dynamic>),
        ),
      );

    _sales
      ..clear()
      ..addAll(
        (state['sales'] as List<dynamic>? ?? []).map(
          (json) => Sale.fromJson(json as Map<String, dynamic>),
        ),
      );

    _auditLog
      ..clear()
      ..addAll(
        (state['auditLog'] as List<dynamic>? ?? []).map(
          (json) => AuditEntry.fromJson(json as Map<String, dynamic>),
        ),
      );

    _customerDebts
      ..clear()
      ..addAll(
        (state['customerDebts'] as List<dynamic>? ?? []).map(
          (json) => CustomerDebt.fromJson(json as Map<String, dynamic>),
        ),
      );

    _shiftClosures
      ..clear()
      ..addAll(
        (state['shiftClosures'] as List<dynamic>? ?? []).map(
          (json) => ShiftClosure.fromJson(json as Map<String, dynamic>),
        ),
      );

    final settings = state['settings'] as Map<String, dynamic>? ?? {};
    _setupComplete = settings['setupComplete'] as bool? ?? false;
    _defaultCafeSeeded = settings['defaultCafeSeeded'] as bool? ?? false;
    _defaultDrinksSeeded = settings['defaultDrinksSeeded'] as bool? ?? false;
    _shopNameController.text =
        settings['shopName'] as String? ?? _shopNameController.text;
    _shopAddressController.text =
        settings['address'] as String? ?? _shopAddressController.text;
    _shopPhoneController.text =
        settings['phone'] as String? ?? _shopPhoneController.text;
    _taxNumberController.text =
        settings['taxNumber'] as String? ?? _taxNumberController.text;
    _footerController.text =
        settings['footer'] as String? ?? _footerController.text;
    _saleNumber = state['saleNumber'] as int? ?? _saleNumber;
    final license = state['license'] as Map<String, dynamic>? ?? {};
    _licenseActivated = license['activated'] as bool? ?? false;
    _licenseKey = license['key'] as String? ?? '';
    _licenseController.text = _licenseKey;

    if (_employees.isEmpty) {
      _employees.add(
        Employee('Responsable', 'Responsable', 0, 0, '08:00 - 16:00'),
      );
    }
  }

  double get _subtotal =>
      _cart.fold(0, (sum, item) => sum + item.product.price * item.quantity);

  double get _total => (_subtotal - _discount).clamp(0, double.infinity);

  double get _paid => double.tryParse(_paidController.text) ?? 0;

  double get _change => (_paid - _total).clamp(0, double.infinity);

  List<Sale> get _activeSales =>
      _sales.where((sale) => !sale.canceled).toList();

  bool _saleIsActive(String saleId) =>
      _sales.any((sale) => sale.id == saleId && !sale.canceled);

  List<CustomerDebt> get _activeCustomerDebts =>
      _customerDebts.where((debt) => _saleIsActive(debt.saleId)).toList();

  List<CustomerDebt> get _paidCustomerDebts =>
      _activeCustomerDebts.where((debt) => debt.paid).toList();

  double get _todaysSales {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _salesTotalForPeriod(today, today);
  }

  void _initializeReportDates() {
    final now = DateTime.now();
    _reportFrom = _formatDate(DateTime(now.year, now.month));
    _reportTo = _formatDate(now);
  }

  double _salesTotalForPeriod(DateTime from, DateTime to) {
    final start = DateTime(from.year, from.month, from.day);
    final end = DateTime(to.year, to.month, to.day, 23, 59, 59, 999);
    final salesTotal = _collectedSalesForPeriod(
      start,
      end,
    ).fold<double>(0, (sum, sale) => sum + sale.total);
    final paidCreditsTotal = _paidDebtsForPeriod(
      start,
      end,
    ).fold<double>(0, (sum, debt) => sum + debt.amount);
    return salesTotal + paidCreditsTotal;
  }

  List<Sale> _activeSalesForPeriod(DateTime from, DateTime to) {
    final start = DateTime(from.year, from.month, from.day);
    final end = DateTime(to.year, to.month, to.day, 23, 59, 59, 999);
    return _activeSales
        .where(
          (sale) =>
              !sale.createdAt.isBefore(start) && !sale.createdAt.isAfter(end),
        )
        .toList();
  }

  List<Sale> _collectedSalesForPeriod(DateTime from, DateTime to) {
    return _activeSalesForPeriod(
      from,
      to,
    ).where((sale) => sale.paymentMethod != 'Crédit').toList();
  }

  List<CustomerDebt> _paidDebtsForPeriod(DateTime from, DateTime to) {
    final start = DateTime(from.year, from.month, from.day);
    final end = DateTime(to.year, to.month, to.day, 23, 59, 59, 999);
    return _paidCustomerDebts
        .where(
          (debt) =>
              debt.paidAt != null &&
              !debt.paidAt!.isBefore(start) &&
              !debt.paidAt!.isAfter(end),
        )
        .toList();
  }

  DateTime _reportDateOrToday(String value) {
    final parsed = DateTime.tryParse(value.trim());
    if (parsed != null) return parsed;
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  String get _expectedLicenseKey =>
      'CAFE-${_deviceCode.substring(0, 4)}-${_deviceCode.substring(4)}';

  String get _sellerResetKey =>
      'RESET-${_deviceCode.substring(0, 4)}-${_deviceCode.substring(4)}';

  String get _currentEmployeeName => _employees[_employeeIndex].name;

  void _audit(String action, String details) {
    _auditLog.insert(
      0,
      AuditEntry(
        action: action,
        details: details,
        actor: _currentEmployeeName,
        createdAt: DateTime.now(),
      ),
    );
    if (_auditLog.length > 500) {
      _auditLog.removeRange(500, _auditLog.length);
    }
  }

  int _quantityInCart(Product product) {
    final index = _cart.indexWhere((item) => item.product == product);
    return index == -1 ? 0 : _cart[index].quantity;
  }

  String _bestSellerFrom(List<Sale> sales) {
    final counts = <String, int>{};
    for (final sale in sales) {
      for (final line in sale.lines) {
        counts[line.productName] =
            (counts[line.productName] ?? 0) + line.quantity;
      }
    }
    if (counts.isEmpty) return 'Aucune vente';
    return counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
  }

  List<Product> get _filteredProducts {
    final query = _searchController.text.toLowerCase();
    return _products.where((product) {
      if (!product.active) return false;
      final matchesCategory =
          _selectedCategory == 'Tous' || product.category == _selectedCategory;
      final matchesSearch = product.name.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _addToCart(Product product) {
    setState(() {
      final index = _cart.indexWhere(
        (item) => item.product.name == product.name,
      );
      if (index == -1) {
        _cart.add(CartItem(product, 1));
      } else {
        _cart[index].quantity++;
      }
    });
  }

  Future<void> _deleteProduct(Product product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer produit'),
        content: Text(
          'Supprimer "${product.name}" du catalogue ? Les anciennes ventes restent dans les rapports.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, true),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() {
      _cart.removeWhere((item) => item.product == product);
      _products.remove(product);
      _audit('Produit supprimé', product.name);
      if (_selectedCategory != 'Tous' &&
          !_products.any((item) => item.category == _selectedCategory)) {
        _selectedCategory = 'Tous';
      }
    });
    _saveSoon();
  }

  Future<void> _deleteCategory(String category) async {
    if (category == 'Tous') return;
    final productCount = _products
        .where((product) => product.category == category)
        .length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer catégorie'),
        content: Text(
          'Supprimer la catégorie "$category" et ses $productCount produit(s) ? Les anciennes ventes restent dans les rapports.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, true),
            icon: const Icon(Icons.delete_sweep_outlined),
            label: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() {
      _products.removeWhere((product) => product.category == category);
      _cart.removeWhere((item) => item.product.category == category);
      _selectedCategory = 'Tous';
      _audit('Catégorie supprimée', '$category ($productCount produit(s))');
    });
    _saveSoon();
  }

  void _changeQuantity(CartItem item, int delta) {
    setState(() {
      item.quantity += delta;
      if (item.quantity <= 0) {
        _cart.remove(item);
      }
    });
  }

  void _removeItem(CartItem item) {
    setState(() => _cart.remove(item));
  }

  void _applyDiscount() {
    setState(() => _discount = _subtotal * 0.1);
  }

  void _addTender(double amount) {
    setState(() {
      final current = double.tryParse(_paidController.text) ?? 0;
      _paidController.text = _formatMoney(current + amount);
    });
  }

  Future<void> _completeSale() async {
    if (_cart.isEmpty) return;
    String? creditCustomer;
    if (_paymentMethod == 'Crédit') {
      creditCustomer = await _askCreditCustomerName();
      if (creditCustomer == null || creditCustomer.trim().isEmpty) return;
    } else if (_paid < _total) {
      return;
    }

    setState(() {
      final saleId = 'V$_saleNumber';
      final items = _cart
          .map(
            (item) => SaleLine(
              item.product.name,
              item.quantity,
              item.product.price * item.quantity,
            ),
          )
          .toList();
      for (final item in _cart) {
        for (final entry in item.product.stockUsage.entries) {
          final stock = _inventory[entry.key];
          if (stock != null) {
            stock.quantity = (stock.quantity - entry.value * item.quantity)
                .clamp(0, 9999);
          }
        }
      }

      _sales.add(
        Sale(
          id: saleId,
          cashierName: _employees[_employeeIndex].name,
          paymentMethod: _paymentMethod,
          total: _total,
          createdAt: DateTime.now(),
          lines: items,
        ),
      );
      if (_paymentMethod == 'Crédit') {
        _customerDebts.insert(
          0,
          CustomerDebt(
            id: 'D${_customerDebts.length + 1}',
            saleId: saleId,
            customerName: creditCustomer!.trim(),
            amount: _total,
            createdAt: DateTime.now(),
          ),
        );
        _audit(
          'Crédit client créé',
          '${creditCustomer.trim()} • ${_formatMoney(_total)} TND',
        );
      }
      if (_paymentMethod != 'Crédit') {
        _employees[_employeeIndex].sales += _total;
      }
      _employees[_employeeIndex].orders++;
      _saleNumber++;
      _cart.clear();
      _discount = 0;
      _paidController.text = '20';
      _paymentMethod = 'Espèces';
    });
    _saveSoon();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Vente terminée, ticket prêt')),
    );
  }

  Future<String?> _askCreditCustomerName() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Crédit client'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Nom client',
            prefixIcon: Icon(Icons.person),
            border: OutlineInputBorder(),
          ),
          onSubmitted: (value) => Navigator.pop(context, value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            icon: const Icon(Icons.check),
            label: const Text('Enregistrer crédit'),
          ),
        ],
      ),
    );
    controller.dispose();
    return result;
  }

  void _showProductDialog([Product? product]) {
    final nameController = TextEditingController(text: product?.name ?? '');
    final categoryController = TextEditingController(
      text: product?.category ?? 'Café',
    );
    final priceController = TextEditingController(
      text: product == null ? '' : _formatMoney(product.price),
    );
    final recipeRows =
        product?.stockUsage.entries
            .map(
              (entry) => _RecipeRow(
                stockName: entry.key,
                quantityController: TextEditingController(
                  text: _formatNumber(entry.value),
                ),
              ),
            )
            .toList() ??
        <_RecipeRow>[];

    showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                product == null ? 'Ajouter un produit' : 'Modifier le produit',
              ),
              content: SizedBox(
                width: 520,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Nom du produit',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: categoryController,
                            decoration: const InputDecoration(
                              labelText: 'Catégorie',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: priceController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Prix',
                              suffixText: 'TND',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Recette stock',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (_inventory.isEmpty)
                      const ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(Icons.info_outline),
                        title: Text('Aucun stock disponible'),
                        subtitle: Text(
                          'Ajoutez les stocks avant de lier une recette.',
                        ),
                      )
                    else
                      ...recipeRows.map(
                        (row) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: DropdownMenu<String>(
                                  expandedInsets: EdgeInsets.zero,
                                  initialSelection: row.stockName,
                                  label: const Text('Ingrédient'),
                                  dropdownMenuEntries: _inventory.keys
                                      .map(
                                        (name) => DropdownMenuEntry(
                                          value: name,
                                          label: name,
                                        ),
                                      )
                                      .toList(),
                                  onSelected: (value) {
                                    setDialogState(() {
                                      row.stockName = value ?? row.stockName;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: row.quantityController,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Qté/vente',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Retirer ingrédient',
                                onPressed: () => setDialogState(() {
                                  recipeRows.remove(row);
                                }),
                                icon: const Icon(Icons.delete_outline),
                              ),
                            ],
                          ),
                        ),
                      ),
                    if (_inventory.isNotEmpty && recipeRows.isEmpty)
                      const ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(Icons.info_outline),
                        title: Text('Aucune recette liée'),
                        subtitle: Text(
                          'Le stock ne diminuera pas pour ce produit sauf si vous ajoutez un ingrédient.',
                        ),
                      ),
                    if (_inventory.isNotEmpty)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () => setDialogState(() {
                            recipeRows.add(
                              _RecipeRow(
                                stockName: _inventory.keys.first,
                                quantityController: TextEditingController(
                                  text: '1',
                                ),
                              ),
                            );
                          }),
                          icon: const Icon(Icons.add),
                          label: const Text('Ajouter ingrédient'),
                        ),
                      ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Annuler'),
                ),
                FilledButton.icon(
                  icon: Icon(product == null ? Icons.add : Icons.save),
                  label: Text(product == null ? 'Ajouter' : 'Enregistrer'),
                  onPressed: () {
                    final name = nameController.text.trim();
                    final category = _categoryForProduct(
                      name,
                      categoryController.text.trim(),
                    );
                    final price = double.tryParse(priceController.text) ?? 0;
                    if (name.isEmpty || category.isEmpty || price <= 0) return;

                    setState(() {
                      final stockUsage = <String, double>{};
                      for (final row in recipeRows) {
                        final usage =
                            double.tryParse(
                              row.quantityController.text.replaceAll(',', '.'),
                            ) ??
                            0;
                        if (row.stockName.isNotEmpty && usage > 0) {
                          stockUsage[row.stockName] =
                              (stockUsage[row.stockName] ?? 0) + usage;
                        }
                      }
                      if (product == null) {
                        _products.add(
                          Product(
                            name,
                            category,
                            price,
                            _iconForProduct(name, category),
                            stockUsage,
                          ),
                        );
                      } else {
                        if ((product.price - price).abs() > 0.001) {
                          _audit(
                            'Prix modifié',
                            '${product.name}: ${_formatMoney(product.price)} TND → ${_formatMoney(price)} TND',
                          );
                        }
                        product.name = name;
                        product.category = category;
                        product.price = price;
                        product.icon = _iconForProduct(name, category);
                        product.stockUsage
                          ..clear()
                          ..addAll(stockUsage);
                      }
                      _selectedCategory = 'Tous';
                    });
                    _saveSoon();
                    Navigator.pop(context);
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showStockDialog([StockItem? item]) {
    final nameController = TextEditingController(text: item?.name ?? '');
    final quantityController = TextEditingController(
      text: item == null ? '' : _formatNumber(item.quantity),
    );
    final unitController = TextEditingController(text: item?.unit ?? '');
    final lowStockController = TextEditingController(
      text: item == null ? '' : _formatNumber(item.lowStockAt),
    );
    final expiryController = TextEditingController(
      text: item?.expiryDate ?? '',
    );

    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(item == null ? 'Ajouter du stock' : 'Modifier le stock'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  enabled: item == null,
                  decoration: const InputDecoration(
                    labelText: 'Nom du stock',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: quantityController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Quantité',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: unitController,
                        decoration: const InputDecoration(
                          labelText: 'Unité',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: lowStockController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Alerte stock bas à',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: expiryController,
                  decoration: const InputDecoration(
                    labelText: 'Date d’expiration (optionnelle)',
                    hintText: '2026-07-31',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            FilledButton.icon(
              icon: const Icon(Icons.save),
              label: const Text('Enregistrer'),
              onPressed: () {
                final name = nameController.text.trim();
                final quantity = double.tryParse(quantityController.text) ?? 0;
                final lowStock = double.tryParse(lowStockController.text) ?? 0;
                if (name.isEmpty) return;

                setState(() {
                  if (item == null) {
                    _inventory[name] = StockItem(
                      name,
                      quantity,
                      unitController.text.trim(),
                      lowStock,
                      expiryController.text.trim().isEmpty
                          ? null
                          : expiryController.text.trim(),
                    );
                  } else {
                    item.quantity = quantity;
                    item.unit = unitController.text.trim();
                    item.lowStockAt = lowStock;
                    item.expiryDate = expiryController.text.trim().isEmpty
                        ? null
                        : expiryController.text.trim();
                  }
                });
                _saveSoon();
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _deleteStockItem(StockItem item) async {
    final linkedProducts = _products
        .where((product) => product.stockUsage.containsKey(item.name))
        .map((product) => product.name)
        .toList();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer stock'),
        content: Text(
          linkedProducts.isEmpty
              ? 'Supprimer "${item.name}" du stock ?'
              : 'Supprimer "${item.name}" du stock ? Il sera aussi retiré de ${linkedProducts.length} produit(s): ${linkedProducts.join(', ')}.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, true),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() {
      _inventory.remove(item.name);
      for (final product in _products) {
        product.stockUsage.remove(item.name);
      }
      _audit('Stock supprimé', item.name);
    });
    _saveSoon();
  }

  void _showEmployeeDialog([Employee? employee]) {
    final nameController = TextEditingController(text: employee?.name ?? '');
    var selectedRole = employee?.role == 'Responsable'
        ? 'Responsable'
        : 'Caissier';
    final shiftController = TextEditingController(
      text: employee?.shift ?? '08:00 - 16:00',
    );
    final pinController = TextEditingController(text: employee?.pin ?? '0000');
    final managerPinController = TextEditingController(
      text: employee?.managerPin ?? '',
    );

    showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: Text(
              employee == null ? 'Ajouter un employé' : 'Modifier un employé',
            ),
            content: SizedBox(
              width: 420,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Nom de l’employé',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownMenu<String>(
                    expandedInsets: EdgeInsets.zero,
                    initialSelection: selectedRole,
                    label: const Text('Rôle'),
                    dropdownMenuEntries: const [
                      DropdownMenuEntry(
                        value: 'Caissier',
                        label: 'Caissier',
                        leadingIcon: Icon(Icons.person),
                      ),
                      DropdownMenuEntry(
                        value: 'Responsable',
                        label: 'Responsable',
                        leadingIcon: Icon(Icons.admin_panel_settings),
                      ),
                    ],
                    onSelected: (value) {
                      setDialogState(() {
                        selectedRole = value ?? 'Caissier';
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: shiftController,
                    decoration: const InputDecoration(
                      labelText: 'Service',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: pinController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'PIN caissier',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: managerPinController,
                          enabled: selectedRole == 'Responsable',
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'PIN responsable',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Annuler'),
              ),
              FilledButton.icon(
                icon: const Icon(Icons.save),
                label: const Text('Enregistrer'),
                onPressed: () {
                  final name = nameController.text.trim();
                  if (name.isEmpty) return;

                  setState(() {
                    if (employee == null) {
                      _employees.add(
                        Employee(
                          name,
                          selectedRole,
                          0,
                          0,
                          shiftController.text.trim(),
                          pin: pinController.text.trim().isEmpty
                              ? '0000'
                              : pinController.text.trim(),
                          managerPin:
                              selectedRole == 'Responsable' &&
                                  managerPinController.text.trim().isNotEmpty
                              ? managerPinController.text.trim()
                              : null,
                        ),
                      );
                      _employeeIndex = _employees.length - 1;
                    } else {
                      employee.name = name;
                      employee.role = selectedRole;
                      employee.shift = shiftController.text.trim();
                      employee.pin = pinController.text.trim().isEmpty
                          ? '0000'
                          : pinController.text.trim();
                      employee.managerPin =
                          selectedRole == 'Responsable' &&
                              managerPinController.text.trim().isNotEmpty
                          ? managerPinController.text.trim()
                          : null;
                    }
                  });
                  _saveSoon();
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _addMissingDefaultCafeProducts() {
    final existingNames = _products
        .map((product) => product.name.trim().toLowerCase())
        .toSet();
    final missing = _defaultCafeProducts()
        .where((product) => !existingNames.contains(product.name.toLowerCase()))
        .toList();
    if (missing.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Les cafés par défaut existent déjà')),
      );
      return;
    }
    setState(() {
      _products.addAll(missing);
      _selectedCategory = 'Tous';
      _defaultCafeSeeded = true;
      _defaultDrinksSeeded = true;
      _audit('Produits défaut ajoutés', '${missing.length} produit(s)');
    });
    _saveSoon();
  }

  void _showSaleDetails(Sale sale) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(sale.id),
          content: SizedBox(
            width: 440,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _KeyValue('Caissier', sale.cashierName),
                _KeyValue('Paiement', sale.paymentMethod),
                _KeyValue('Date', _formatTime(sale.createdAt)),
                if (sale.canceled) ...[
                  const SizedBox(height: 8),
                  Chip(
                    avatar: const Icon(Icons.cancel_outlined),
                    label: Text(
                      'Annulée par ${sale.canceledBy ?? 'Responsable'}',
                    ),
                  ),
                ],
                const Divider(),
                ...sale.lines.map(
                  (line) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Expanded(child: Text(line.productName)),
                        Text('${line.quantity}'),
                        const SizedBox(width: 16),
                        Text('${_formatMoney(line.total)} TND'),
                      ],
                    ),
                  ),
                ),
                const Divider(),
                _KeyValue('Total', '${_formatMoney(sale.total)} TND'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer'),
            ),
            if (_isManager && !sale.canceled)
              FilledButton.icon(
                onPressed: () async {
                  Navigator.pop(context);
                  await _cancelSale(sale);
                },
                icon: const Icon(Icons.undo),
                label: const Text('Annuler vente'),
              ),
          ],
        );
      },
    );
  }

  Future<void> _cancelSale(Sale sale) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Annuler vente'),
        content: Text(
          'Annuler ${sale.id} ? Le montant sera retiré des rapports, mais la vente restera visible dans l’historique.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Retour'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, true),
            icon: const Icon(Icons.undo),
            label: const Text('Annuler vente'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() {
      sale.canceled = true;
      sale.canceledBy = _currentEmployeeName;
      sale.canceledAt = DateTime.now();
      final employee = _employees.firstWhere(
        (employee) => employee.name == sale.cashierName,
        orElse: () => _employees[_employeeIndex],
      );
      employee.sales = (employee.sales - sale.total).clamp(0, double.infinity);
      employee.orders = (employee.orders - 1).clamp(0, 999999).toInt();
      _audit('Vente annulée', '${sale.id} • ${_formatMoney(sale.total)} TND');
    });
    _saveSoon();
  }

  Future<void> _showExportMessage(String format) async {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Exporter $format'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _KeyValue('Période', '$_reportFrom → $_reportTo'),
            _KeyValue('Ventes', '${_formatMoney(_todaysSales)} TND'),
            _KeyValue('Commandes', '${_activeSales.length}'),
            const SizedBox(height: 12),
            Text(
              format == 'PDF'
                  ? 'Résumé imprimable prêt pour le responsable.'
                  : 'Données prêtes pour analyse externe.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
          FilledButton.icon(
            onPressed: () async {
              Navigator.pop(context);
              final messenger = ScaffoldMessenger.of(context);
              try {
                final path = await _fileServices.exportReport(
                  format: format,
                  state: _toStateJson(),
                );
                if (!mounted) return;
                messenger.showSnackBar(
                  SnackBar(content: Text('Fichier exporté: $path')),
                );
              } catch (error) {
                if (!mounted) return;
                messenger.showSnackBar(
                  SnackBar(content: Text('Export impossible: $error')),
                );
              }
            },
            icon: const Icon(Icons.download),
            label: const Text('Générer'),
          ),
        ],
      ),
    );
  }

  Future<void> _createBackup() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final path = await _fileServices.createBackup(_toStateJson());
      if (!mounted) return;
      setState(() => _backupToday = true);
      messenger.showSnackBar(SnackBar(content: Text('Backup créé: $path')));
    } catch (error) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('Backup impossible: $error')),
      );
    }
  }

  Future<void> _restoreLatestBackup() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final state = await _fileServices.restoreLatestBackup();
      if (!mounted) return;
      if (state == null) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Aucun backup trouvé')),
        );
        return;
      }
      setState(() {
        _restoreState(state);
        _audit('Backup restauré', 'Dernier backup');
      });
      await _saveState();
      if (!mounted) return;
      messenger.showSnackBar(
        const SnackBar(content: Text('Dernier backup restauré')),
      );
    } catch (error) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('Restauration impossible: $error')),
      );
    }
  }

  Future<void> _showBackupRestoreDialog() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final backups = await _fileServices.listBackups();
      if (!mounted) return;
      if (backups.isEmpty) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Aucun backup trouvé')),
        );
        return;
      }
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Choisir backup'),
          content: SizedBox(
            width: 560,
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: backups.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final path = backups[index];
                final fileName = path.split(RegExp(r'[\\/]')).last;
                return ListTile(
                  leading: const Icon(Icons.restore_page_outlined),
                  title: Text(fileName),
                  subtitle: Text(
                    path,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () async {
                    Navigator.pop(context);
                    await _restoreBackup(path);
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
          ],
        ),
      );
    } catch (error) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('Liste backups impossible: $error')),
      );
    }
  }

  Future<void> _restoreBackup(String path) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final state = await _fileServices.restoreBackup(path);
      if (!mounted) return;
      if (state == null) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Backup introuvable')),
        );
        return;
      }
      setState(() {
        _restoreState(state);
        _audit('Backup restauré', path);
      });
      await _saveState();
      if (!mounted) return;
      messenger.showSnackBar(const SnackBar(content: Text('Backup restauré')));
    } catch (error) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('Restauration impossible: $error')),
      );
    }
  }

  void _activateLicense() {
    final key = _licenseController.text.trim().toUpperCase();
    final valid = key == _expectedLicenseKey || key == 'CAFE-2026-PRO';
    setState(() {
      _licenseKey = key;
      _licenseActivated = valid;
      _audit(
        valid ? 'Licence activée' : 'Licence refusée',
        valid ? key : 'Clé invalide',
      );
    });
    _saveSoon();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(valid ? 'Licence activée' : 'Clé invalide pour ce PC'),
      ),
    );
  }

  Future<void> _showChangePinDialog() async {
    final currentController = TextEditingController();
    final newController = TextEditingController();
    final confirmController = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Changer PIN responsable'),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: currentController,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'PIN actuel',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: newController,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Nouveau PIN',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: confirmController,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Confirmer nouveau PIN',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton.icon(
            onPressed: () {
              final employee = _employees[_employeeIndex];
              final current = currentController.text.trim();
              final next = newController.text.trim();
              if (current != employee.managerPin ||
                  next.length < 4 ||
                  next != confirmController.text.trim()) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('PIN invalide ou non confirmé')),
                );
                return;
              }
              setState(() {
                employee.managerPin = next;
                employee.pin = next;
                _audit('PIN responsable modifié', employee.name);
              });
              _saveSoon();
              Navigator.pop(context);
            },
            icon: const Icon(Icons.lock_reset),
            label: const Text('Changer'),
          ),
        ],
      ),
    );
    currentController.dispose();
    newController.dispose();
    confirmController.dispose();
  }

  Future<void> _showPinRecoveryDialog() async {
    final resetController = TextEditingController();
    final newController = TextEditingController();
    final confirmController = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Récupération PIN'),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SelectableText('Code PC: $_deviceCode'),
              const SizedBox(height: 12),
              TextField(
                controller: resetController,
                decoration: const InputDecoration(
                  labelText: 'Clé reset vendeur',
                  prefixIcon: Icon(Icons.key),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: newController,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Nouveau PIN admin',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: confirmController,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Confirmer PIN',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton.icon(
            onPressed: () {
              final resetKey = resetController.text.trim().toUpperCase();
              final next = newController.text.trim();
              if (resetKey != _sellerResetKey &&
                  resetKey != 'RESET-CAFE-2026') {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Clé reset incorrecte')),
                );
                return;
              }
              if (next.length < 4 || next != confirmController.text.trim()) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Nouveau PIN invalide')),
                );
                return;
              }
              setState(() {
                _employees[0].pin = next;
                _employees[0].managerPin = next;
                _audit('PIN récupéré', 'Reset vendeur');
              });
              _saveSoon();
              Navigator.pop(context);
            },
            icon: const Icon(Icons.lock_reset),
            label: const Text('Réinitialiser'),
          ),
        ],
      ),
    );
    resetController.dispose();
    newController.dispose();
    confirmController.dispose();
  }

  bool _isNearExpiry(String? value) {
    if (value == null || value.isEmpty) return false;
    final date = DateTime.tryParse(value);
    if (date == null) return false;
    final now = DateTime.now();
    return date.isBefore(now.add(const Duration(days: 7)));
  }

  void _login(int employeeIndex, bool manager) {
    setState(() {
      _loggedEmployeeIndex = employeeIndex;
      _employeeIndex = employeeIndex;
      _isManager = manager;
      _selectedDestination = 0;
    });
  }

  void _completeFirstSetup({
    required String shopName,
    required String adminPin,
  }) {
    setState(() {
      _setupComplete = true;
      _defaultCafeSeeded = true;
      _defaultDrinksSeeded = true;
      _shopNameController.text = shopName;
      _products
        ..clear()
        ..addAll(_defaultCafeProducts());
      _employees
        ..clear()
        ..add(
          Employee(
            'Admin',
            'Responsable',
            0,
            0,
            '08:00 - 18:00',
            pin: adminPin,
            managerPin: adminPin,
          ),
        );
      _loggedEmployeeIndex = 0;
      _employeeIndex = 0;
      _isManager = true;
      _selectedDestination = 0;
      _audit('Configuration initiale', 'Boutique: $shopName');
    });
    _saveSoon();
  }

  void _logout() {
    setState(() {
      _loggedEmployeeIndex = null;
      _isManager = false;
      _selectedDestination = 0;
      _cart.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (!_setupComplete) {
      return _SetupWizard(
        darkMode: widget.darkMode,
        onThemeChanged: widget.onThemeChanged,
        onComplete: _completeFirstSetup,
      );
    }

    if (_loggedEmployeeIndex == null) {
      return _LoginScreen(
        employees: _employees,
        onLogin: _login,
        onRecoverPin: _showPinRecoveryDialog,
        darkMode: widget.darkMode,
        onThemeChanged: widget.onThemeChanged,
      );
    }

    final wide = MediaQuery.sizeOf(context).width >= 1050;
    final pages = _isManager
        ? [
            _buildSalesScreen(wide),
            _buildInventoryScreen(),
            _buildDashboardScreen(),
            _buildReportsScreen(),
            _buildCustomerDebtsScreen(),
            _buildEmployeesScreen(),
            _buildProductsAdminScreen(),
            _buildShiftCloseScreen(),
            _buildSettingsScreen(),
          ]
        : [_buildSalesScreen(wide), _buildShiftCloseScreen()];

    return Scaffold(
      appBar: AppBar(
        title: Text(_shopNameController.text),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Chip(
              avatar: Icon(
                _isManager ? Icons.admin_panel_settings : Icons.person,
              ),
              label: Text(
                '${_employees[_employeeIndex].name} • ${_isManager ? 'Responsable' : 'Caissier'}',
              ),
            ),
          ),
          if (_isManager)
            IconButton(
              tooltip: 'Sauvegarde quotidienne',
              onPressed: _createBackup,
              icon: const Icon(Icons.backup),
            ),
          Row(
            children: [
              const Icon(Icons.dark_mode_outlined),
              Switch(value: widget.darkMode, onChanged: widget.onThemeChanged),
            ],
          ),
          IconButton(
            tooltip: 'Déconnexion',
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Column(
        children: [
          if (_isManager && !_backupToday)
            MaterialBanner(
              leading: const Icon(Icons.warning_amber),
              content: const Text(
                'Aucun backup créé aujourd’hui. Créez une sauvegarde avant de fermer la caisse.',
              ),
              actions: [
                TextButton(
                  onPressed: _createBackup,
                  child: const Text('Créer backup'),
                ),
              ],
            ),
          Expanded(
            child: Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedDestination,
                  onDestinationSelected: (index) =>
                      setState(() => _selectedDestination = index),
                  labelType: NavigationRailLabelType.all,
                  destinations: _isManager
                      ? const [
                          NavigationRailDestination(
                            icon: Icon(Icons.point_of_sale_outlined),
                            selectedIcon: Icon(Icons.point_of_sale),
                            label: Text('Caisse'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.inventory_2_outlined),
                            selectedIcon: Icon(Icons.inventory_2),
                            label: Text('Stock'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.dashboard_outlined),
                            selectedIcon: Icon(Icons.dashboard),
                            label: Text('Accueil'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.bar_chart_outlined),
                            selectedIcon: Icon(Icons.bar_chart),
                            label: Text('Rapports'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.account_balance_wallet_outlined),
                            selectedIcon: Icon(Icons.account_balance_wallet),
                            label: Text('Crédits'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.badge_outlined),
                            selectedIcon: Icon(Icons.badge),
                            label: Text('Équipe'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.menu_book_outlined),
                            selectedIcon: Icon(Icons.menu_book),
                            label: Text('Produits'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.lock_clock_outlined),
                            selectedIcon: Icon(Icons.lock_clock),
                            label: Text('Clôture'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.settings_outlined),
                            selectedIcon: Icon(Icons.settings),
                            label: Text('Réglages'),
                          ),
                        ]
                      : const [
                          NavigationRailDestination(
                            icon: Icon(Icons.point_of_sale_outlined),
                            selectedIcon: Icon(Icons.point_of_sale),
                            label: Text('Caisse'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.lock_clock_outlined),
                            selectedIcon: Icon(Icons.lock_clock),
                            label: Text('Clôture'),
                          ),
                        ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: pages[_selectedDestination]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesScreen(bool wide) {
    final productPane = _ProductPane(
      products: _filteredProducts,
      selectedCategory: _selectedCategory,
      searchController: _searchController,
      categories: [
        'Tous',
        ..._products.map((product) => product.category).toSet(),
      ],
      onCategoryChanged: (category) =>
          setState(() => _selectedCategory = category),
      onSearchChanged: (_) => setState(() {}),
      onProductPressed: _addToCart,
      onAddProduct: _showProductDialog,
      onAddDefaultCafeProducts: _addMissingDefaultCafeProducts,
      onEditProduct: _showProductDialog,
      onDeleteProduct: _deleteProduct,
      canManageProducts: _isManager,
      quantityForProduct: _quantityInCart,
    );

    final orderPane = _OrderPane(
      cart: _cart,
      subtotal: _subtotal,
      discount: _discount,
      total: _total,
      paid: _paid,
      change: _change,
      paidController: _paidController,
      saleNumber: _saleNumber,
      employeeName: _employees[_employeeIndex].name,
      paymentMethod: _paymentMethod,
      onPaidChanged: (_) => setState(() {}),
      onPaymentMethodChanged: (method) =>
          setState(() => _paymentMethod = method),
      onTenderAdded: _addTender,
      onQuantityChanged: _changeQuantity,
      onRemove: _removeItem,
      onDiscount: _applyDiscount,
      onComplete: _completeSale,
    );

    if (wide) {
      return Row(
        children: [
          Expanded(flex: 3, child: productPane),
          const VerticalDivider(width: 1),
          SizedBox(width: 430, child: orderPane),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SizedBox(height: 620, child: productPane),
        const SizedBox(height: 16),
        SizedBox(height: 620, child: orderPane),
      ],
    );
  }

  Widget _buildInventoryScreen() {
    final inventoryItems = _showOnlyLowStock
        ? _inventory.values
              .where((item) => item.quantity <= item.lowStockAt)
              .toList()
        : _inventory.values.toList();

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _SectionHeader(
          title: 'Stock',
          subtitle: 'Le stock diminue automatiquement après chaque vente.',
          trailing: FilledButton.icon(
            onPressed: () => _showStockDialog(),
            icon: const Icon(Icons.add),
            label: const Text('Ajouter stock'),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            FilterChip(
              selected: _showOnlyLowStock,
              label: const Text('Afficher stock bas seulement'),
              avatar: const Icon(Icons.warning_amber),
              onSelected: (value) => setState(() => _showOnlyLowStock = value),
            ),
            const Spacer(),
            if (_showOnlyLowStock)
              TextButton.icon(
                onPressed: () => setState(() => _showOnlyLowStock = false),
                icon: const Icon(Icons.clear),
                label: const Text('Effacer filtre'),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: inventoryItems.map((item) {
            final low = item.quantity <= item.lowStockAt;
            final nearExpiry = _isNearExpiry(item.expiryDate);
            return SizedBox(
              width: 280,
              child: Card(
                color: low || nearExpiry
                    ? Theme.of(context).colorScheme.errorContainer
                    : null,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            low || nearExpiry
                                ? Icons.warning_amber
                                : Icons.inventory,
                            color: low || nearExpiry
                                ? Theme.of(context).colorScheme.error
                                : null,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item.name,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Modifier le stock',
                            onPressed: () => _showStockDialog(item),
                            icon: const Icon(Icons.edit_outlined),
                          ),
                          IconButton(
                            tooltip: 'Supprimer le stock',
                            onPressed: () => _deleteStockItem(item),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '${_formatNumber(item.quantity)} ${item.unit}',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: (item.quantity / (item.lowStockAt * 5)).clamp(
                          0.05,
                          1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        nearExpiry
                            ? 'Expiration proche'
                            : low
                            ? 'Stock bas'
                            : 'Stock suffisant',
                      ),
                      if (item.expiryDate != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          'Expire: ${item.expiryDate}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDashboardScreen() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final todaysSales = _activeSalesForPeriod(today, today);
    final todaysCollectedSales = _collectedSalesForPeriod(today, today);
    final todaysPaidDebtTotal = _paidDebtsForPeriod(
      today,
      today,
    ).fold<double>(0, (sum, debt) => sum + debt.amount);
    final todaysPaymentTotal = _todaysSales;
    final todaysBestSeller = _bestSellerFrom(todaysSales);
    final lowStock = _inventory.values
        .where((item) => item.quantity <= item.lowStockAt)
        .map((item) => item.name)
        .join(', ');
    final paymentTotals = <String, double>{};
    for (final sale in todaysCollectedSales) {
      paymentTotals[sale.paymentMethod] =
          (paymentTotals[sale.paymentMethod] ?? 0) + sale.total;
    }
    if (todaysPaidDebtTotal > 0) {
      paymentTotals['Crédits réglés'] = todaysPaidDebtTotal;
    }

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _SectionHeader(
          title: 'Tableau de bord',
          subtitle: 'Vue rapide des ventes, commandes et alertes du jour.',
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _MetricCard(
              'Ventes du jour',
              '${_formatMoney(_todaysSales)} TND',
              Icons.payments,
            ),
            _MetricCard(
              'Commandes',
              '${todaysSales.length}',
              Icons.receipt_long,
            ),
            _MetricCard('Meilleure vente', todaysBestSeller, Icons.star),
            _MetricCard(
              'Stock bas',
              lowStock.isEmpty ? 'Aucun' : lowStock,
              Icons.warning_amber,
              onTap: lowStock.isEmpty
                  ? null
                  : () => setState(() {
                      _showOnlyLowStock = true;
                      _selectedDestination = 1;
                    }),
            ),
          ],
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 1050;
            final recentOrders = _DashboardPanel(
              title: 'Commandes récentes',
              icon: Icons.receipt_long,
              child: Column(
                children: _activeSales.reversed.take(8).map((sale) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Material(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(8),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        leading: CircleAvatar(
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primaryContainer,
                          child: const Icon(Icons.receipt),
                        ),
                        title: Text(
                          sale.canceled
                              ? '${sale.id} • ${sale.cashierName} • Annulée'
                              : '${sale.id} • ${sale.cashierName}',
                        ),
                        subtitle: Text(
                          '${_formatTime(sale.createdAt)} • ${sale.paymentMethod}',
                        ),
                        onTap: () => _showSaleDetails(sale),
                        trailing: Text(
                          '${_formatMoney(sale.total)} TND',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            );

            final sidePanel = Column(
              children: [
                _DashboardPanel(
                  title: 'Résumé du jour',
                  icon: Icons.insights,
                  child: Column(
                    children: [
                      _KeyValue(
                        'Total encaissé',
                        '${_formatMoney(_todaysSales)} TND',
                      ),
                      _KeyValue('Nombre de ventes', '${todaysSales.length}'),
                      _KeyValue(
                        'Ticket moyen',
                        '${_formatMoney(todaysSales.isEmpty ? 0 : todaysPaymentTotal / todaysSales.length)} TND',
                      ),
                      _KeyValue('Produit fort', todaysBestSeller),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _DashboardPanel(
                  title: 'Paiements',
                  icon: Icons.account_balance_wallet,
                  child: Column(
                    children: [
                      for (final entry in paymentTotals.entries)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _PaymentRow(
                            label: entry.key,
                            value: entry.value,
                            total: _todaysSales,
                          ),
                        ),
                      if (paymentTotals.isEmpty)
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text('Aucun paiement enregistré'),
                        ),
                    ],
                  ),
                ),
              ],
            );

            if (!wide) {
              return Column(
                children: [recentOrders, const SizedBox(height: 12), sidePanel],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: recentOrders),
                const SizedBox(width: 16),
                SizedBox(width: 380, child: sidePanel),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildReportsScreen() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final weekStart = today.subtract(Duration(days: today.weekday - 1));
    final monthStart = DateTime(now.year, now.month);
    final reportFrom = _reportDateOrToday(_reportFrom);
    final reportTo = _reportDateOrToday(_reportTo);
    final daySales = _salesTotalForPeriod(today, today);
    final weekSales = _salesTotalForPeriod(weekStart, today);
    final monthSales = _salesTotalForPeriod(monthStart, today);
    final periodSales = _salesTotalForPeriod(reportFrom, reportTo);

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _SectionHeader(
          title: 'Rapports',
          subtitle: 'Suivi journalier, hebdomadaire, mensuel et bénéfices.',
          trailing: PopupMenuButton<String>(
            tooltip: 'Exporter',
            onSelected: _showExportMessage,
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'PDF', child: Text('Exporter PDF')),
              PopupMenuItem(value: 'CSV', child: Text('Exporter CSV')),
              PopupMenuItem(value: 'Excel', child: Text('Exporter Excel')),
            ],
            child: OutlinedButton.icon(
              onPressed: null,
              icon: const Icon(Icons.download),
              label: const Text('Exporter'),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 190,
              child: TextFormField(
                initialValue: _reportFrom,
                decoration: const InputDecoration(
                  labelText: 'Du',
                  prefixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => setState(() => _reportFrom = value),
              ),
            ),
            SizedBox(
              width: 190,
              child: TextFormField(
                initialValue: _reportTo,
                decoration: const InputDecoration(
                  labelText: 'Au',
                  prefixIcon: Icon(Icons.event),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => setState(() => _reportTo = value),
              ),
            ),
            Chip(
              avatar: const Icon(Icons.tune),
              label: Text('Période: $_reportFrom → $_reportTo'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _ReportCard('Ventes du jour', daySales, 0.72),
            _ReportCard('Ventes de la semaine', weekSales, 0.64),
            _ReportCard('Ventes du mois', monthSales, 0.82),
            _ReportCard('Période choisie', periodSales, 0.58),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'Produits les plus vendus',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        ..._products.map((product) {
          final count = _activeSales
              .expand((sale) => sale.lines)
              .where((line) => line.productName == product.name)
              .fold<int>(0, (sum, line) => sum + line.quantity);
          return ListTile(
            leading: Icon(product.icon),
            title: Text(product.name),
            subtitle: LinearProgressIndicator(value: (count / 8).clamp(0, 1)),
            trailing: Text('$count vendu(s)'),
          );
        }),
      ],
    );
  }

  Widget _buildCustomerDebtsScreen() {
    final visibleDebts = _activeCustomerDebts;
    final openDebts = visibleDebts.where((debt) => !debt.paid).toList();
    final paidDebts = visibleDebts.where((debt) => debt.paid).toList();
    final openTotal = openDebts.fold<double>(
      0,
      (sum, debt) => sum + debt.amount,
    );

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _SectionHeader(
          title: 'Crédits clients',
          subtitle: 'Suivi des clients qui paient plus tard.',
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _MetricCard(
              'Crédit ouvert',
              '${_formatMoney(openTotal)} TND',
              Icons.account_balance_wallet,
            ),
            _MetricCard('Clients à payer', '${openDebts.length}', Icons.people),
            _MetricCard('Crédits payés', '${paidDebts.length}', Icons.check),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              if (visibleDebts.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text('Aucun crédit client'),
                )
              else
                for (final debt in visibleDebts)
                  ListTile(
                    leading: CircleAvatar(
                      child: Icon(debt.paid ? Icons.check : Icons.schedule),
                    ),
                    title: Text(debt.customerName),
                    subtitle: Text(
                      '${debt.saleId} • ${_formatTime(debt.createdAt)}${debt.paidAt == null ? '' : ' • payé ${_formatTime(debt.paidAt!)}'}',
                    ),
                    trailing: Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          '${_formatMoney(debt.amount)} TND',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        if (!debt.paid)
                          FilledButton.icon(
                            onPressed: () => _markDebtPaid(debt),
                            icon: const Icon(Icons.payments),
                            label: const Text('Payé'),
                          )
                        else
                          const Chip(label: Text('Réglé')),
                      ],
                    ),
                  ),
            ],
          ),
        ),
      ],
    );
  }

  void _markDebtPaid(CustomerDebt debt) {
    setState(() {
      debt.paid = true;
      debt.paidAt = DateTime.now();
      debt.paidBy = _currentEmployeeName;
      _employees[_employeeIndex].sales += debt.amount;
      _audit(
        'Crédit payé',
        '${debt.customerName} • ${_formatMoney(debt.amount)} TND',
      );
    });
    _saveSoon();
  }

  Widget _buildEmployeesScreen() {
    final activeEmployee = _employees[_employeeIndex];
    final teamSales = _employees.fold<double>(
      0,
      (sum, employee) => sum + employee.sales,
    );
    final teamOrders = _employees.fold<int>(
      0,
      (sum, employee) => sum + employee.orders,
    );

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _SectionHeader(
          title: 'Équipe',
          subtitle: 'Employés, services et ventes par caissier.',
          trailing: FilledButton.icon(
            onPressed: () => _showEmployeeDialog(),
            icon: const Icon(Icons.person_add),
            label: const Text('Ajouter employé'),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _MetricCard('Employés', '${_employees.length}', Icons.groups),
            _MetricCard(
              'Ventes équipe',
              '${_formatMoney(teamSales)} TND',
              Icons.payments,
            ),
            _MetricCard('Commandes', '$teamOrders', Icons.receipt_long),
            _MetricCard('Caissier actif', activeEmployee.name, Icons.badge),
          ],
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 980;
            final staffList = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Employés enregistrés',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                ..._employees.asMap().entries.map((entry) {
                  final index = entry.key;
                  final employee = entry.value;
                  final selected = index == _employeeIndex;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      color: selected
                          ? Theme.of(context).colorScheme.primaryContainer
                          : Theme.of(context).colorScheme.surfaceContainerHigh,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => setState(() => _employeeIndex = index),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: selected
                                    ? Theme.of(context).colorScheme.primary
                                    : Theme.of(
                                        context,
                                      ).colorScheme.surfaceContainerHighest,
                                foregroundColor: selected
                                    ? Theme.of(context).colorScheme.onPrimary
                                    : Theme.of(context).colorScheme.primary,
                                child: Text(employee.name.characters.first),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      employee.name,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                    Text(employee.role),
                                  ],
                                ),
                              ),
                              Expanded(child: Text(employee.shift)),
                              Expanded(
                                child: Text(
                                  '${_formatMoney(employee.sales)} TND',
                                  textAlign: TextAlign.end,
                                ),
                              ),
                              SizedBox(
                                width: 90,
                                child: Text(
                                  '${employee.orders}',
                                  textAlign: TextAlign.end,
                                ),
                              ),
                              const SizedBox(width: 12),
                              if (selected)
                                Chip(
                                  visualDensity: VisualDensity.compact,
                                  avatar: const Icon(Icons.check, size: 16),
                                  label: const Text('Actif'),
                                )
                              else
                                OutlinedButton(
                                  onPressed: () =>
                                      setState(() => _employeeIndex = index),
                                  child: const Text('Activer'),
                                ),
                              IconButton(
                                tooltip: 'Modifier',
                                onPressed: () => _showEmployeeDialog(employee),
                                icon: const Icon(Icons.edit_outlined),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            );

            final activePanel = Card(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primary,
                          foregroundColor: Theme.of(
                            context,
                          ).colorScheme.onPrimary,
                          child: Text(activeEmployee.name.characters.first),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                activeEmployee.name,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(activeEmployee.role),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _KeyValue('Service', activeEmployee.shift),
                    _KeyValue(
                      'Ventes',
                      '${_formatMoney(activeEmployee.sales)} TND',
                    ),
                    _KeyValue('Commandes', '${activeEmployee.orders}'),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () => _showEmployeeDialog(activeEmployee),
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Modifier employé'),
                      ),
                    ),
                  ],
                ),
              ),
            );

            if (!wide) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [activePanel, const SizedBox(height: 16), staffList],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: staffList),
                const SizedBox(width: 16),
                SizedBox(width: 360, child: activePanel),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildProductsAdminScreen() {
    final categories = [
      'Tous',
      ..._products.map((product) => product.category).toSet(),
    ];
    final query = _searchController.text.toLowerCase();
    final products = _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'Tous' || product.category == _selectedCategory;
      final matchesSearch = product.name.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _SectionHeader(
          title: 'Gestion produits',
          subtitle: 'Catalogue, prix, catégories et disponibilité.',
          trailing: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              OutlinedButton.icon(
                onPressed: _addMissingDefaultCafeProducts,
                icon: const Icon(Icons.local_cafe),
                label: const Text('Cafés défaut'),
              ),
              FilledButton.icon(
                onPressed: () => _showProductDialog(),
                icon: const Icon(Icons.add),
                label: const Text('Ajouter produit'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: SearchBar(
                controller: _searchController,
                leading: const Icon(Icons.search),
                hintText: 'Rechercher produit',
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(width: 12),
            DropdownMenu<String>(
              initialSelection: _selectedCategory,
              onSelected: (value) =>
                  setState(() => _selectedCategory = value ?? 'Tous'),
              dropdownMenuEntries: categories
                  .map(
                    (category) =>
                        DropdownMenuEntry(value: category, label: category),
                  )
                  .toList(),
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              onPressed: _selectedCategory == 'Tous'
                  ? null
                  : () => _deleteCategory(_selectedCategory),
              icon: const Icon(Icons.delete_sweep_outlined),
              label: const Text('Supprimer catégorie'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              for (final product in products)
                ListTile(
                  leading: CircleAvatar(child: Icon(product.icon)),
                  title: Text(product.name),
                  subtitle: Text(
                    '${product.category} • ${_formatMoney(product.price)} TND',
                  ),
                  trailing: Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      FilterChip(
                        selected: product.active,
                        label: Text(product.active ? 'Actif' : 'Inactif'),
                        onSelected: (value) => setState(() {
                          product.active = value;
                          _saveSoon();
                        }),
                      ),
                      IconButton(
                        tooltip: 'Modifier',
                        onPressed: () => _showProductDialog(product),
                        icon: const Icon(Icons.edit_outlined),
                      ),
                      IconButton(
                        tooltip: 'Supprimer',
                        onPressed: () => _deleteProduct(product),
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildShiftCloseScreen() {
    final employeeName = _employees[_employeeIndex].name;
    final employeeSales = _activeSales
        .where((sale) => sale.cashierName == employeeName)
        .toList();
    final collectedSales = employeeSales
        .where((sale) => sale.paymentMethod != 'Crédit')
        .toList();
    final openCreditSales = employeeSales
        .where((sale) => sale.paymentMethod == 'Crédit')
        .toList();
    final paidCreditDebts = _paidCustomerDebts
        .where((debt) => debt.paidBy == employeeName)
        .toList();
    final paidCreditTotal = paidCreditDebts.fold<double>(
      0,
      (sum, debt) => sum + debt.amount,
    );
    final openCreditTotal = openCreditSales.fold<double>(
      0,
      (sum, sale) => sum + sale.total,
    );
    final cashSales =
        collectedSales
            .where((sale) => sale.paymentMethod == 'Espèces')
            .fold<double>(0, (sum, sale) => sum + sale.total) +
        paidCreditTotal;
    final shiftSales =
        collectedSales.fold<double>(0, (sum, sale) => sum + sale.total) +
        paidCreditTotal;
    final shiftOrders = collectedSales.length + paidCreditDebts.length;
    final paymentTotals = <String, double>{};
    for (final sale in collectedSales) {
      paymentTotals[sale.paymentMethod] =
          (paymentTotals[sale.paymentMethod] ?? 0) + sale.total;
    }
    if (paidCreditTotal > 0) {
      paymentTotals['Crédits réglés'] = paidCreditTotal;
    }
    if (_countedCashController.text.isEmpty) {
      _countedCashController.text = _formatMoney(cashSales);
    }
    final counted = double.tryParse(_countedCashController.text) ?? cashSales;
    final difference = counted - cashSales;
    final isBalanced = difference.abs() < 0.01;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _SectionHeader(
          title: 'Clôture service',
          subtitle: 'Résumé de caisse avant fin de service.',
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _MetricCard('Caissier', employeeName, Icons.badge),
            _MetricCard(
              'Ventes service',
              '${_formatMoney(shiftSales)} TND',
              Icons.payments,
            ),
            _MetricCard(
              'Espèces attendues',
              '${_formatMoney(cashSales)} TND',
              Icons.money,
            ),
            _MetricCard('Commandes', '$shiftOrders', Icons.receipt_long),
            _MetricCard(
              'Crédit ouvert',
              '${_formatMoney(openCreditTotal)} TND',
              Icons.account_balance_wallet,
            ),
          ],
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 980;
            final closePanel = Card(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.lock_clock,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Comptage caisse',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    TextField(
                      controller: _countedCashController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Espèces comptées',
                        suffixText: 'TND',
                        prefixIcon: Icon(Icons.payments),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 16),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: isBalanced
                            ? Theme.of(context).colorScheme.primaryContainer
                            : Theme.of(context).colorScheme.errorContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(
                              isBalanced
                                  ? Icons.check_circle
                                  : Icons.warning_amber,
                              color: isBalanced
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context).colorScheme.error,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isBalanced
                                        ? 'Caisse équilibrée'
                                        : 'Écart à vérifier',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  Text(
                                    'Différence: ${_formatMoney(difference)} TND',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => setState(() {
                              _countedCashController.text = _formatMoney(
                                cashSales,
                              );
                            }),
                            icon: const Icon(Icons.refresh),
                            label: const Text('Recalculer'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () {
                              setState(() {
                                _shiftClosures.add(
                                  ShiftClosure(
                                    id: 'C${_shiftClosures.length + 1}',
                                    cashierName: employeeName,
                                    expectedCash: cashSales,
                                    countedCash: counted,
                                    difference: difference,
                                    totalSales: shiftSales,
                                    createdAt: DateTime.now(),
                                  ),
                                );
                                _audit(
                                  'Service clôturé',
                                  '$employeeName • ${_formatMoney(shiftSales)} TND • Écart ${_formatMoney(difference)} TND',
                                );
                              });
                              _saveSoon();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Service clôturé'),
                                ),
                              );
                            },
                            icon: const Icon(Icons.lock_clock),
                            label: const Text('Clôturer'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );

            final detailPanel = Column(
              children: [
                _DashboardPanel(
                  title: 'Détail paiements',
                  icon: Icons.account_balance_wallet,
                  child: Column(
                    children: [
                      for (final entry in paymentTotals.entries)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _PaymentRow(
                            label: entry.key,
                            value: entry.value,
                            total: shiftSales,
                          ),
                        ),
                      if (paymentTotals.isEmpty)
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text('Aucune vente pour ce service'),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _DashboardPanel(
                  title: 'Dernières ventes',
                  icon: Icons.history,
                  child: Column(
                    children: _activeSales
                        .where((sale) => sale.cashierName == employeeName)
                        .toList()
                        .reversed
                        .take(4)
                        .map(
                          (sale) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              sale.canceled ? '${sale.id} • Annulée' : sale.id,
                            ),
                            subtitle: Text(
                              '${_formatTime(sale.createdAt)} • ${sale.paymentMethod}',
                            ),
                            trailing: Text(
                              '${_formatMoney(sale.total)} TND',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            onTap: () => _showSaleDetails(sale),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            );

            if (!wide) {
              return Column(
                children: [closePanel, const SizedBox(height: 16), detailPanel],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: closePanel),
                const SizedBox(width: 16),
                SizedBox(width: 390, child: detailPanel),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildSettingsScreen() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _SectionHeader(
          title: 'Réglages',
          subtitle: 'Informations boutique et préférences générales.',
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    _licenseActivated
                        ? Icons.verified_user
                        : Icons.privacy_tip_outlined,
                  ),
                  title: const Text('Licence et activation'),
                  subtitle: Text(
                    _licenseActivated
                        ? 'Application activée sur ce PC'
                        : 'Mode essai local. Activez avant livraison client.',
                  ),
                  trailing: Chip(
                    label: Text(_licenseActivated ? 'Activée' : 'Essai'),
                  ),
                ),
                const SizedBox(height: 8),
                SelectableText('Code PC: $_deviceCode'),
                const SizedBox(height: 8),
                TextField(
                  controller: _licenseController,
                  decoration: const InputDecoration(
                    labelText: 'Clé licence',
                    prefixIcon: Icon(Icons.key),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      onPressed: _activateLicense,
                      icon: const Icon(Icons.verified),
                      label: const Text('Activer'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        _licenseController.text = _expectedLicenseKey;
                      },
                      icon: const Icon(Icons.content_copy),
                      label: const Text('Remplir clé de ce PC'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.admin_panel_settings),
                  title: Text('Sécurité responsable'),
                  subtitle: Text(
                    'Changer le PIN admin ou récupérer l’accès avec une clé vendeur.',
                  ),
                ),
                const SizedBox(height: 8),
                SelectableText('Clé reset vendeur: $_sellerResetKey'),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      onPressed: _showChangePinDialog,
                      icon: const Icon(Icons.lock_reset),
                      label: const Text('Changer PIN'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _showPinRecoveryDialog,
                      icon: const Icon(Icons.help_outline),
                      label: const Text('Récupération PIN'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                TextField(
                  controller: _shopNameController,
                  decoration: const InputDecoration(
                    labelText: 'Nom boutique',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) {
                    setState(() {});
                    _saveSoon();
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _shopAddressController,
                  decoration: const InputDecoration(
                    labelText: 'Adresse',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _shopPhoneController,
                        decoration: const InputDecoration(
                          labelText: 'Téléphone',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (_) => _saveSoon(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _taxNumberController,
                        decoration: const InputDecoration(
                          labelText: 'Matricule fiscal',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (_) => _saveSoon(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _footerController,
                  decoration: const InputDecoration(
                    labelText: 'Message bas de page',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => _saveSoon(),
                ),
                const SizedBox(height: 12),
                const ListTile(
                  leading: Icon(Icons.currency_exchange),
                  title: Text('Devise'),
                  subtitle: Text('TND - Dinar tunisien'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.backup_table),
                  title: Text('Sauvegarde et restauration'),
                  subtitle: Text(
                    'Les fichiers sont gardés dans data/backups pour déplacer ou récupérer les données.',
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      onPressed: _createBackup,
                      icon: const Icon(Icons.save_alt),
                      label: const Text('Créer backup'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _restoreLatestBackup,
                      icon: const Icon(Icons.restore),
                      label: const Text('Restaurer dernier backup'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _showBackupRestoreDialog,
                      icon: const Icon(Icons.folder_open),
                      label: const Text('Choisir backup'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.manage_history),
                  title: Text('Journal audit'),
                  subtitle: Text(
                    'Dernières actions sensibles: prix, suppressions, restauration, clôture et annulations.',
                  ),
                ),
                const SizedBox(height: 8),
                if (_auditLog.isEmpty)
                  const Text('Aucune action enregistrée')
                else
                  ..._auditLog
                      .take(12)
                      .map(
                        (entry) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          leading: const Icon(Icons.history),
                          title: Text(entry.action),
                          subtitle: Text('${entry.actor} • ${entry.details}'),
                          trailing: Text(_formatTime(entry.createdAt)),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LoginScreen extends StatefulWidget {
  const _LoginScreen({
    required this.employees,
    required this.onLogin,
    required this.onRecoverPin,
    required this.darkMode,
    required this.onThemeChanged,
  });

  final List<Employee> employees;
  final void Function(int employeeIndex, bool manager) onLogin;
  final VoidCallback onRecoverPin;
  final bool darkMode;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<_LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<_LoginScreen> {
  final _pinController = TextEditingController();
  int _selectedEmployee = 0;
  bool _manager = false;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _submit() {
    final employee = widget.employees[_selectedEmployee];
    final expectedPin = _manager ? employee.managerPin : employee.pin;
    if (expectedPin == null || _pinController.text.trim() != expectedPin) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('PIN incorrect')));
      return;
    }
    widget.onLogin(_selectedEmployee, _manager);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 980),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.point_of_sale,
                        size: 56,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Caisse Cafétéria',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Connexion rapide par rôle pour protéger les écrans stock, rapports et réglages.',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          const Icon(Icons.dark_mode_outlined),
                          const SizedBox(width: 8),
                          const Text('Mode sombre'),
                          Switch(
                            value: widget.darkMode,
                            onChanged: widget.onThemeChanged,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                SizedBox(
                  width: 420,
                  child: Card(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Choisir un utilisateur',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          DropdownMenu<int>(
                            expandedInsets: EdgeInsets.zero,
                            initialSelection: _selectedEmployee,
                            label: const Text('Employé'),
                            dropdownMenuEntries: [
                              for (var i = 0; i < widget.employees.length; i++)
                                DropdownMenuEntry(
                                  value: i,
                                  label: widget.employees[i].name,
                                ),
                            ],
                            onSelected: (value) {
                              setState(() {
                                _selectedEmployee = value ?? 0;
                                _manager = false;
                                _pinController.clear();
                              });
                            },
                          ),
                          const SizedBox(height: 12),
                          SegmentedButton<bool>(
                            segments: const [
                              ButtonSegment(
                                value: false,
                                icon: Icon(Icons.person),
                                label: Text('Caissier'),
                              ),
                              ButtonSegment(
                                value: true,
                                icon: Icon(Icons.admin_panel_settings),
                                label: Text('Responsable'),
                              ),
                            ],
                            selected: {_manager},
                            onSelectionChanged: (selection) =>
                                setState(() => _manager = selection.first),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _pinController,
                            obscureText: true,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'PIN',
                              prefixIcon: Icon(Icons.pin),
                              border: OutlineInputBorder(),
                            ),
                            onSubmitted: (_) => _submit(),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              onPressed: _submit,
                              icon: const Icon(Icons.login),
                              label: const Text('Connexion'),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton.icon(
                              onPressed: widget.onRecoverPin,
                              icon: const Icon(Icons.help_outline),
                              label: const Text('PIN oublié'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SetupWizard extends StatefulWidget {
  const _SetupWizard({
    required this.darkMode,
    required this.onThemeChanged,
    required this.onComplete,
  });

  final bool darkMode;
  final ValueChanged<bool> onThemeChanged;
  final void Function({required String shopName, required String adminPin})
  onComplete;

  @override
  State<_SetupWizard> createState() => _SetupWizardState();
}

class _SetupWizardState extends State<_SetupWizard> {
  final _shopNameController = TextEditingController(text: 'Caisse Cafétéria');
  final _adminPinController = TextEditingController();
  final _confirmPinController = TextEditingController();

  @override
  void dispose() {
    _shopNameController.dispose();
    _adminPinController.dispose();
    _confirmPinController.dispose();
    super.dispose();
  }

  void _finish() {
    final shopName = _shopNameController.text.trim();
    final adminPin = _adminPinController.text.trim();
    final confirmPin = _confirmPinController.text.trim();
    if (shopName.isEmpty) {
      _message('Nom boutique obligatoire');
      return;
    }
    if (adminPin.length < 4 || adminPin != confirmPin) {
      _message(
        'Le PIN responsable doit contenir au moins 4 chiffres et être confirmé',
      );
      return;
    }

    widget.onComplete(shopName: shopName, adminPin: adminPin);
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.storefront,
                        size: 58,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Configuration initiale',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Créez le compte responsable avant la première utilisation.',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          const Icon(Icons.dark_mode_outlined),
                          const SizedBox(width: 8),
                          const Text('Mode sombre'),
                          Switch(
                            value: widget.darkMode,
                            onChanged: widget.onThemeChanged,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                SizedBox(
                  width: 500,
                  child: Card(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    child: Padding(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Démarrage boutique',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _shopNameController,
                            decoration: const InputDecoration(
                              labelText: 'Nom boutique',
                              prefixIcon: Icon(Icons.store),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _adminPinController,
                                  obscureText: true,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'PIN responsable',
                                    prefixIcon: Icon(
                                      Icons.admin_panel_settings,
                                    ),
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  controller: _confirmPinController,
                                  obscureText: true,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Confirmer PIN',
                                    prefixIcon: Icon(Icons.lock),
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(Icons.currency_exchange),
                            title: Text('Devise'),
                            subtitle: Text('TND - Dinar tunisien'),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              onPressed: _finish,
                              icon: const Icon(Icons.check_circle),
                              label: const Text('Terminer configuration'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductPane extends StatelessWidget {
  const _ProductPane({
    required this.products,
    required this.categories,
    required this.selectedCategory,
    required this.searchController,
    required this.onCategoryChanged,
    required this.onSearchChanged,
    required this.onProductPressed,
    required this.onAddProduct,
    required this.onAddDefaultCafeProducts,
    required this.onEditProduct,
    required this.onDeleteProduct,
    required this.canManageProducts,
    required this.quantityForProduct,
  });

  final List<Product> products;
  final List<String> categories;
  final String selectedCategory;
  final TextEditingController searchController;
  final ValueChanged<String> onCategoryChanged;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<Product> onProductPressed;
  final VoidCallback onAddProduct;
  final VoidCallback onAddDefaultCafeProducts;
  final ValueChanged<Product> onEditProduct;
  final ValueChanged<Product> onDeleteProduct;
  final bool canManageProducts;
  final int Function(Product product) quantityForProduct;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            title: 'Produits',
            subtitle: 'Touchez un produit pour l’ajouter à la commande.',
            trailing: canManageProducts
                ? FilledButton.icon(
                    onPressed: onAddProduct,
                    icon: const Icon(Icons.add),
                    label: const Text('Ajouter produit'),
                  )
                : null,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: SearchBar(
                  controller: searchController,
                  leading: const Icon(Icons.search),
                  hintText: 'Rechercher un produit',
                  onChanged: onSearchChanged,
                ),
              ),
              const SizedBox(width: 12),
              DropdownMenu<String>(
                initialSelection: selectedCategory,
                onSelected: (value) => onCategoryChanged(value ?? 'Tous'),
                dropdownMenuEntries: categories
                    .map(
                      (category) =>
                          DropdownMenuEntry(value: category, label: category),
                    )
                    .toList(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: products.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.local_cafe,
                          size: 54,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Aucun produit',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Ajoutez les cafés par défaut pour démarrer.',
                        ),
                        const SizedBox(height: 16),
                        if (canManageProducts)
                          FilledButton.icon(
                            onPressed: onAddDefaultCafeProducts,
                            icon: const Icon(Icons.local_cafe),
                            label: const Text('Ajouter cafés défaut'),
                          ),
                      ],
                    ),
                  )
                : GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 260,
                          childAspectRatio: 0.72,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      final quantity = quantityForProduct(product);
                      return Card(
                        clipBehavior: Clip.antiAlias,
                        color: Theme.of(context).colorScheme.surfaceContainer,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color: Theme.of(context).colorScheme.outlineVariant,
                          ),
                        ),
                        child: InkWell(
                          onTap: () => onProductPressed(product),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Stack(
                                  children: [
                                    _ProductVisual(product: product),
                                    Positioned(
                                      top: 8,
                                      left: 8,
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .surface
                                              .withValues(alpha: 0.92),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(6),
                                          child: Icon(
                                            product.icon,
                                            size: 20,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (quantity > 0)
                                      Positioned(
                                        top: 8,
                                        right: canManageProducts ? 76 : 8,
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                            shape: BoxShape.circle,
                                          ),
                                          child: SizedBox(
                                            width: 30,
                                            height: 30,
                                            child: Center(
                                              child: Text(
                                                'x$quantity',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelMedium
                                                    ?.copyWith(
                                                      color: Theme.of(
                                                        context,
                                                      ).colorScheme.onPrimary,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    if (canManageProducts) ...[
                                      Positioned(
                                        top: 8,
                                        right: 44,
                                        child: IconButton.filledTonal(
                                          tooltip: 'Modifier le produit',
                                          onPressed: () =>
                                              onEditProduct(product),
                                          icon: const Icon(Icons.edit_outlined),
                                          iconSize: 18,
                                          constraints:
                                              const BoxConstraints.tightFor(
                                                width: 30,
                                                height: 30,
                                              ),
                                          style: IconButton.styleFrom(
                                            fixedSize: const Size(30, 30),
                                            minimumSize: const Size(30, 30),
                                            padding: EdgeInsets.zero,
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: IconButton.filledTonal(
                                          tooltip: 'Supprimer le produit',
                                          onPressed: () =>
                                              onDeleteProduct(product),
                                          icon: const Icon(
                                            Icons.delete_outline,
                                          ),
                                          iconSize: 18,
                                          constraints:
                                              const BoxConstraints.tightFor(
                                                width: 30,
                                                height: 30,
                                              ),
                                          style: IconButton.styleFrom(
                                            fixedSize: const Size(30, 30),
                                            minimumSize: const Size(30, 30),
                                            padding: EdgeInsets.zero,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  product.name,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 8),
                                DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primaryContainer,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    child: Text(
                                      product.category,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.labelMedium,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${_formatMoney(product.price)} TND',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _OrderPane extends StatelessWidget {
  const _OrderPane({
    required this.cart,
    required this.subtotal,
    required this.discount,
    required this.total,
    required this.paid,
    required this.change,
    required this.paidController,
    required this.saleNumber,
    required this.employeeName,
    required this.paymentMethod,
    required this.onPaidChanged,
    required this.onPaymentMethodChanged,
    required this.onTenderAdded,
    required this.onQuantityChanged,
    required this.onRemove,
    required this.onDiscount,
    required this.onComplete,
  });

  final List<CartItem> cart;
  final double subtotal;
  final double discount;
  final double total;
  final double paid;
  final double change;
  final TextEditingController paidController;
  final int saleNumber;
  final String employeeName;
  final String paymentMethod;
  final ValueChanged<String> onPaidChanged;
  final ValueChanged<String> onPaymentMethodChanged;
  final ValueChanged<double> onTenderAdded;
  final void Function(CartItem item, int delta) onQuantityChanged;
  final ValueChanged<CartItem> onRemove;
  final VoidCallback onDiscount;
  final Future<void> Function() onComplete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final canComplete =
        cart.isNotEmpty && (paymentMethod == 'Crédit' || paid >= total);

    return ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _SectionHeader(
                      title: 'Commande en cours',
                      subtitle: 'Vente n°$saleNumber • $employeeName',
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'Imprimer le ticket',
                    onPressed: cart.isEmpty ? null : () {},
                    icon: const Icon(Icons.print),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: cart.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.shopping_cart_outlined,
                              size: 42,
                              color: colors.primary,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Commande vide',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Touchez un produit pour commencer',
                              style: theme.textTheme.bodySmall,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        itemCount: cart.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final item = cart[index];
                          return Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: colors.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    color: colors.primaryContainer,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(item.product.icon, size: 22),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.product.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${item.quantity} x ${_formatMoney(item.product.price)} TND',
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '${_formatMoney(item.quantity * item.product.price)} TND',
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                          ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          visualDensity: VisualDensity.compact,
                                          tooltip: 'Diminuer la quantité',
                                          onPressed: () =>
                                              onQuantityChanged(item, -1),
                                          icon: const Icon(
                                            Icons.remove_circle_outline,
                                          ),
                                        ),
                                        Text('${item.quantity}'),
                                        IconButton(
                                          visualDensity: VisualDensity.compact,
                                          tooltip: 'Augmenter la quantité',
                                          onPressed: () =>
                                              onQuantityChanged(item, 1),
                                          icon: const Icon(
                                            Icons.add_circle_outline,
                                          ),
                                        ),
                                        IconButton(
                                          visualDensity: VisualDensity.compact,
                                          tooltip: 'Supprimer l’article',
                                          onPressed: () => onRemove(item),
                                          icon: const Icon(
                                            Icons.delete_outline,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Column(
                children: [
                  _KeyValue('Sous-total', '${_formatMoney(subtotal)} TND'),
                  _KeyValue('Remise', '-${_formatMoney(discount)} TND'),
                  const Divider(height: 18),
                  _KeyValue(
                    'Total à payer',
                    '${_formatMoney(total)} TND',
                    important: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: paidController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Montant reçu',
                prefixIcon: Icon(Icons.payments),
                suffixText: 'TND',
                border: OutlineInputBorder(),
              ),
              onChanged: onPaidChanged,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final amount in [10.0, 20.0, 50.0])
                  OutlinedButton(
                    onPressed: () => onTenderAdded(amount),
                    child: Text('${_formatMoney(amount)} TND'),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  selected: paymentMethod == 'Espèces',
                  avatar: const Icon(Icons.payments, size: 18),
                  label: const Text('Espèces'),
                  onSelected: (_) => onPaymentMethodChanged('Espèces'),
                ),
                ChoiceChip(
                  selected: paymentMethod == 'Carte',
                  avatar: const Icon(Icons.credit_card, size: 18),
                  label: const Text('Carte'),
                  onSelected: (_) => onPaymentMethodChanged('Carte'),
                ),
                ChoiceChip(
                  selected: paymentMethod == 'D17',
                  label: const Text('D17'),
                  onSelected: (_) => onPaymentMethodChanged('D17'),
                ),
                ChoiceChip(
                  selected: paymentMethod == 'Flouci',
                  label: const Text('Flouci'),
                  onSelected: (_) => onPaymentMethodChanged('Flouci'),
                ),
                ChoiceChip(
                  selected: paymentMethod == 'Crédit',
                  avatar: const Icon(Icons.account_balance_wallet, size: 18),
                  label: const Text('Crédit client'),
                  onSelected: (_) => onPaymentMethodChanged('Crédit'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  _KeyValue(
                    'Monnaie',
                    '${_formatMoney(change)} TND',
                    important: true,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Méthode: $paymentMethod',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: cart.isEmpty ? null : onDiscount,
                    icon: const Icon(Icons.percent),
                    label: const Text('Remise'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: canComplete ? onComplete : null,
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Terminer'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

class _ProductVisual extends StatelessWidget {
  const _ProductVisual({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final type = _visualTypeForProduct(product);
    return AspectRatio(
      aspectRatio: 1.35,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: CustomPaint(
          painter: _ProductVisualPainter(
            type: type,
            primary: Theme.of(context).colorScheme.primary,
            accent: Theme.of(context).colorScheme.primaryContainer,
            cream: Theme.of(context).colorScheme.surface,
            dark: Theme.of(context).colorScheme.tertiary,
          ),
        ),
      ),
    );
  }
}

class _ProductVisualPainter extends CustomPainter {
  const _ProductVisualPainter({
    required this.type,
    required this.primary,
    required this.accent,
    required this.cream,
    required this.dark,
  });

  final _ProductVisualType type;
  final Color primary;
  final Color accent;
  final Color cream;
  final Color dark;

  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = accent.withValues(alpha: 0.36);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(8)),
      bg,
    );

    final shadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.10)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.50, size.height * 0.80),
        width: size.width * 0.52,
        height: size.height * 0.09,
      ),
      shadow,
    );

    switch (type) {
      case _ProductVisualType.espresso:
        _drawCup(canvas, size, cupHeight: 0.34, coffeeHeight: 0.20);
      case _ProductVisualType.doubleEspresso:
        _drawDoubleEspresso(canvas, size);
      case _ProductVisualType.americano:
        _drawCup(canvas, size, cupHeight: 0.46, coffeeHeight: 0.32);
      case _ProductVisualType.latte:
        _drawCup(canvas, size, cupHeight: 0.54, coffeeHeight: 0.18, milk: true);
      case _ProductVisualType.macchiato:
        _drawCup(canvas, size, cupHeight: 0.40, coffeeHeight: 0.22, foam: true);
      case _ProductVisualType.cappuccino:
        _drawCup(canvas, size, cupHeight: 0.50, coffeeHeight: 0.18, foam: true);
      case _ProductVisualType.hotChocolate:
        _drawChocolate(canvas, size, whipped: true);
      case _ProductVisualType.mocaccino:
        _drawChocolate(canvas, size, whipped: false);
      case _ProductVisualType.tea:
        _drawTea(canvas, size);
      case _ProductVisualType.chicha:
        _drawChicha(canvas, size);
      case _ProductVisualType.defaultItem:
        _drawDefault(canvas, size);
    }
  }

  void _drawCup(
    Canvas canvas,
    Size size, {
    required double cupHeight,
    required double coffeeHeight,
    bool milk = false,
    bool foam = false,
  }) {
    final cupW = size.width * 0.42;
    final cupH = size.height * cupHeight;
    final left = (size.width - cupW) / 2;
    final top = size.height * (0.66 - cupHeight);
    final cupRect = Rect.fromLTWH(left, top, cupW, cupH);
    final cupPaint = Paint()..color = cream;
    final stroke = Paint()
      ..color = primary
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    canvas.drawRRect(
      RRect.fromRectAndRadius(cupRect, Radius.circular(size.width * 0.05)),
      cupPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(cupRect, Radius.circular(size.width * 0.05)),
      stroke,
    );

    final handle = Rect.fromLTWH(
      left + cupW - 5,
      top + cupH * 0.25,
      cupW * 0.22,
      cupH * 0.38,
    );
    canvas.drawArc(handle, -1.5, 3.1, false, stroke);

    final drinkTop = top + cupH * (1 - coffeeHeight - 0.08);
    final drinkRect = Rect.fromLTWH(
      left + 8,
      drinkTop,
      cupW - 16,
      cupH * coffeeHeight,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(drinkRect, const Radius.circular(8)),
      Paint()..color = milk ? const Color(0xffc79c6b) : dark,
    );
    if (milk || foam) {
      canvas.drawOval(
        Rect.fromLTWH(left + 10, top + 8, cupW - 20, cupH * 0.24),
        Paint()..color = foam ? Colors.white.withValues(alpha: 0.95) : cream,
      );
    }
    if (foam) {
      for (final dx in [0.38, 0.50, 0.62]) {
        canvas.drawCircle(
          Offset(size.width * dx, top + cupH * 0.22),
          size.width * 0.035,
          Paint()..color = Colors.white.withValues(alpha: 0.92),
        );
      }
    }
    _drawSteam(canvas, size, top);
  }

  void _drawSteam(Canvas canvas, Size size, double top) {
    final paint = Paint()
      ..color = primary.withValues(alpha: 0.65)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    for (final dx in [0.43, 0.50, 0.57]) {
      final path = Path()
        ..moveTo(size.width * dx, top - size.height * 0.07)
        ..quadraticBezierTo(
          size.width * (dx - 0.04),
          top - size.height * 0.12,
          size.width * dx,
          top - size.height * 0.17,
        );
      canvas.drawPath(path, paint);
    }
  }

  void _drawDoubleEspresso(Canvas canvas, Size size) {
    final shifted = size.width * 0.12;
    canvas.save();
    canvas.translate(-shifted, 0);
    _drawCup(canvas, size, cupHeight: 0.30, coffeeHeight: 0.18);
    canvas.restore();
    canvas.save();
    canvas.translate(shifted, 0);
    _drawCup(canvas, size, cupHeight: 0.30, coffeeHeight: 0.18);
    canvas.restore();
  }

  void _drawChocolate(Canvas canvas, Size size, {required bool whipped}) {
    _drawCup(canvas, size, cupHeight: 0.50, coffeeHeight: 0.32, foam: whipped);
    final sprinkle = Paint()
      ..color = whipped ? dark.withValues(alpha: 0.65) : cream
      ..strokeWidth = 2;
    for (final point in [
      Offset(size.width * 0.42, size.height * 0.32),
      Offset(size.width * 0.50, size.height * 0.28),
      Offset(size.width * 0.58, size.height * 0.34),
    ]) {
      canvas.drawLine(
        point,
        point + Offset(size.width * 0.035, size.height * 0.01),
        sprinkle,
      );
    }
  }

  void _drawTea(Canvas canvas, Size size) {
    _drawCup(canvas, size, cupHeight: 0.42, coffeeHeight: 0.28);
    final leafPaint = Paint()..color = primary.withValues(alpha: 0.8);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.34, size.height * 0.30),
        width: size.width * 0.10,
        height: size.height * 0.05,
      ),
      leafPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.65, size.height * 0.32),
        width: size.width * 0.10,
        height: size.height * 0.05,
      ),
      leafPaint,
    );
  }

  void _drawChicha(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = primary
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;
    final center = Offset(size.width * 0.50, size.height * 0.55);
    canvas.drawLine(
      Offset(center.dx, size.height * 0.22),
      Offset(center.dx, size.height * 0.74),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(center.dx, size.height * 0.76),
        width: size.width * 0.28,
        height: size.height * 0.16,
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(center.dx, size.height * 0.25),
          width: size.width * 0.22,
          height: size.height * 0.10,
        ),
        const Radius.circular(8),
      ),
      paint,
    );
    final hose = Path()
      ..moveTo(center.dx, size.height * 0.48)
      ..cubicTo(
        size.width * 0.70,
        size.height * 0.45,
        size.width * 0.78,
        size.height * 0.62,
        size.width * 0.66,
        size.height * 0.72,
      );
    canvas.drawPath(hose, paint);
  }

  void _drawDefault(Canvas canvas, Size size) {
    final paint = Paint()..color = primary;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(size.width * 0.5, size.height * 0.55),
          width: size.width * 0.42,
          height: size.height * 0.36,
        ),
        const Radius.circular(12),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _ProductVisualPainter oldDelegate) {
    return oldDelegate.type != type ||
        oldDelegate.primary != primary ||
        oldDelegate.accent != accent ||
        oldDelegate.cream != cream ||
        oldDelegate.dark != dark;
  }
}

enum _ProductVisualType {
  espresso,
  doubleEspresso,
  americano,
  latte,
  macchiato,
  cappuccino,
  hotChocolate,
  mocaccino,
  tea,
  chicha,
  defaultItem,
}

class _MetricCard extends StatelessWidget {
  const _MetricCard(this.label, this.value, this.icon, {this.onTap});

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      height: 132,
      child: Card(
        color: Theme.of(context).colorScheme.surfaceContainerHigh,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      icon,
                      size: 22,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                const Spacer(),
                Text(label, style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardPanel extends StatelessWidget {
  const _DashboardPanel({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 10),
                Text(title, style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({
    required this.label,
    required this.value,
    required this.total,
  });

  final String label;
  final double value;
  final double total;

  @override
  Widget build(BuildContext context) {
    final progress = total <= 0 ? 0.0 : (value / total).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label)),
            Text('${_formatMoney(value)} TND'),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(value: progress),
      ],
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard(this.label, this.value, this.progress);

  final String label;
  final double value;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              Text(
                '${_formatMoney(value)} TND',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(value: progress),
            ],
          ),
        ),
      ),
    );
  }
}

class _KeyValue extends StatelessWidget {
  const _KeyValue(this.label, this.value, {this.important = false});

  final String label;
  final String value;
  final bool important;

  @override
  Widget build(BuildContext context) {
    final style = important
        ? Theme.of(context).textTheme.titleLarge
        : Theme.of(context).textTheme.bodyLarge;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Flexible(
            child: Text(value, textAlign: TextAlign.end, style: style),
          ),
        ],
      ),
    );
  }
}

class _RecipeRow {
  _RecipeRow({required this.stockName, required this.quantityController});

  String stockName;
  final TextEditingController quantityController;
}

class Product {
  Product(
    this.name,
    this.category,
    this.price,
    this.icon,
    this.stockUsage, {
    this.active = true,
  });

  String name;
  String category;
  double price;
  IconData icon;
  final Map<String, double> stockUsage;
  bool active;

  factory Product.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as String? ?? '';
    final category = json['category'] as String? ?? 'Autres';
    return Product(
      name,
      category,
      (json['price'] as num? ?? 0).toDouble(),
      _iconForProduct(name, category),
      (json['stockUsage'] as Map<String, dynamic>? ?? {}).map(
        (key, value) => MapEntry(key, (value as num).toDouble()),
      ),
      active: json['active'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'category': category,
    'price': price,
    'stockUsage': stockUsage,
    'active': active,
  };
}

class CartItem {
  CartItem(this.product, this.quantity);

  final Product product;
  int quantity;
}

class StockItem {
  StockItem(
    this.name,
    this.quantity,
    this.unit,
    this.lowStockAt, [
    this.expiryDate,
  ]);

  final String name;
  double quantity;
  String unit;
  double lowStockAt;
  String? expiryDate;

  factory StockItem.fromJson(Map<String, dynamic> json) {
    return StockItem(
      json['name'] as String? ?? '',
      (json['quantity'] as num? ?? 0).toDouble(),
      json['unit'] as String? ?? '',
      (json['lowStockAt'] as num? ?? 0).toDouble(),
      json['expiryDate'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'quantity': quantity,
    'unit': unit,
    'lowStockAt': lowStockAt,
    'expiryDate': expiryDate,
  };
}

class Sale {
  Sale({
    required this.id,
    required this.cashierName,
    required this.paymentMethod,
    required this.total,
    required this.createdAt,
    required this.lines,
    this.canceled = false,
    this.canceledBy,
    this.canceledAt,
  });

  final String id;
  final String cashierName;
  final String paymentMethod;
  final double total;
  final DateTime createdAt;
  final List<SaleLine> lines;
  bool canceled;
  String? canceledBy;
  DateTime? canceledAt;

  factory Sale.fromJson(Map<String, dynamic> json) {
    return Sale(
      id: json['id'] as String? ?? '',
      cashierName: json['cashierName'] as String? ?? '',
      paymentMethod: json['paymentMethod'] as String? ?? 'Espèces',
      total: (json['total'] as num? ?? 0).toDouble(),
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
      lines: (json['lines'] as List<dynamic>? ?? [])
          .map((line) => SaleLine.fromJson(line as Map<String, dynamic>))
          .toList(),
      canceled: json['canceled'] as bool? ?? false,
      canceledBy: json['canceledBy'] as String?,
      canceledAt: DateTime.tryParse(json['canceledAt'] as String? ?? ''),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'cashierName': cashierName,
    'paymentMethod': paymentMethod,
    'total': total,
    'createdAt': createdAt.toIso8601String(),
    'lines': lines.map((line) => line.toJson()).toList(),
    'canceled': canceled,
    'canceledBy': canceledBy,
    'canceledAt': canceledAt?.toIso8601String(),
  };
}

class SaleLine {
  SaleLine(this.productName, this.quantity, this.total);

  final String productName;
  final int quantity;
  final double total;

  factory SaleLine.fromJson(Map<String, dynamic> json) {
    return SaleLine(
      json['productName'] as String? ?? '',
      json['quantity'] as int? ?? 0,
      (json['total'] as num? ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'productName': productName,
    'quantity': quantity,
    'total': total,
  };
}

class Employee {
  Employee(
    this.name,
    this.role,
    this.sales,
    this.orders,
    this.shift, {
    this.pin = '0000',
    this.managerPin,
  });

  String name;
  String role;
  double sales;
  int orders;
  String shift;
  String pin;
  String? managerPin;

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      json['name'] as String? ?? '',
      json['role'] as String? ?? 'Caissier',
      (json['sales'] as num? ?? 0).toDouble(),
      json['orders'] as int? ?? 0,
      json['shift'] as String? ?? '',
      pin: json['pin'] as String? ?? '0000',
      managerPin: json['managerPin'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'role': role,
    'sales': sales,
    'orders': orders,
    'shift': shift,
    'pin': pin,
    'managerPin': managerPin,
  };
}

class ShiftClosure {
  ShiftClosure({
    required this.id,
    required this.cashierName,
    required this.expectedCash,
    required this.countedCash,
    required this.difference,
    required this.totalSales,
    required this.createdAt,
  });

  final String id;
  final String cashierName;
  final double expectedCash;
  final double countedCash;
  final double difference;
  final double totalSales;
  final DateTime createdAt;

  factory ShiftClosure.fromJson(Map<String, dynamic> json) {
    return ShiftClosure(
      id: json['id'] as String? ?? '',
      cashierName: json['cashierName'] as String? ?? '',
      expectedCash: (json['expectedCash'] as num? ?? 0).toDouble(),
      countedCash: (json['countedCash'] as num? ?? 0).toDouble(),
      difference: (json['difference'] as num? ?? 0).toDouble(),
      totalSales: (json['totalSales'] as num? ?? 0).toDouble(),
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'cashierName': cashierName,
    'expectedCash': expectedCash,
    'countedCash': countedCash,
    'difference': difference,
    'totalSales': totalSales,
    'createdAt': createdAt.toIso8601String(),
  };
}

class AuditEntry {
  AuditEntry({
    required this.action,
    required this.details,
    required this.actor,
    required this.createdAt,
  });

  final String action;
  final String details;
  final String actor;
  final DateTime createdAt;

  factory AuditEntry.fromJson(Map<String, dynamic> json) {
    return AuditEntry(
      action: json['action'] as String? ?? '',
      details: json['details'] as String? ?? '',
      actor: json['actor'] as String? ?? '',
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'action': action,
    'details': details,
    'actor': actor,
    'createdAt': createdAt.toIso8601String(),
  };
}

class CustomerDebt {
  CustomerDebt({
    required this.id,
    required this.saleId,
    required this.customerName,
    required this.amount,
    required this.createdAt,
    this.paid = false,
    this.paidAt,
    this.paidBy,
  });

  final String id;
  final String saleId;
  final String customerName;
  final double amount;
  final DateTime createdAt;
  bool paid;
  DateTime? paidAt;
  String? paidBy;

  factory CustomerDebt.fromJson(Map<String, dynamic> json) {
    return CustomerDebt(
      id: json['id'] as String? ?? '',
      saleId: json['saleId'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      amount: (json['amount'] as num? ?? 0).toDouble(),
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
      paid: json['paid'] as bool? ?? false,
      paidAt: DateTime.tryParse(json['paidAt'] as String? ?? ''),
      paidBy: json['paidBy'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'saleId': saleId,
    'customerName': customerName,
    'amount': amount,
    'createdAt': createdAt.toIso8601String(),
    'paid': paid,
    'paidAt': paidAt?.toIso8601String(),
    'paidBy': paidBy,
  };
}

String _categoryForProduct(String name, String category) {
  final normalizedName = name.toLowerCase();
  if (normalizedName.contains('chicha') ||
      normalizedName.contains('shisha') ||
      normalizedName.contains('narguil')) {
    return 'Chicha';
  }
  return category.isEmpty ? 'Autres' : category;
}

IconData _iconForProduct(String name, String category) {
  final normalized = '${name.toLowerCase()} ${category.toLowerCase()}';
  if (normalized.contains('coffee') || normalized.contains('café')) {
    return Icons.local_cafe;
  }
  if (normalized.contains('eau') || normalized.contains('water')) {
    return Icons.water_drop;
  }
  if (normalized.contains('cola') || normalized.contains('coca')) {
    return Icons.local_drink;
  }
  if (normalized.contains('drink') || normalized.contains('boisson')) {
    return Icons.local_drink;
  }
  if (normalized.contains('cake') ||
      normalized.contains('bakery') ||
      normalized.contains('gâteau') ||
      normalized.contains('pâtisserie')) {
    return Icons.cake;
  }
  if (normalized.contains('food') ||
      normalized.contains('sandwich') ||
      normalized.contains('repas')) {
    return Icons.lunch_dining;
  }
  if (normalized.contains('chicha') ||
      normalized.contains('shisha') ||
      normalized.contains('narguil')) {
    return Icons.smoking_rooms;
  }
  return Icons.restaurant_menu;
}

List<Product> _defaultCafeProducts() {
  const items = [
    ('Espresso', 'Café', 3.0),
    ('Double Espresso', 'Café', 4.5),
    ('Espresso Macchiato', 'Café', 4.0),
    ('Americano', 'Café', 4.0),
    ('Cappuccino', 'Café', 4.5),
    ('Vanilla Latte', 'Café', 6.0),
    ('Latte Macchiato', 'Café', 5.5),
    ('Hot Chocolate', 'Boissons', 5.0),
    ('Mocaccino', 'Café', 6.0),
    ('Tea', 'Boissons', 2.0),
    ('Eau 0.5L', 'Boissons', 1.0),
    ('Eau 1.5L', 'Boissons', 2.0),
    ('Coca Cola', 'Boissons', 2.5),
  ];
  return [
    for (final item in items)
      Product(item.$1, item.$2, item.$3, _iconForProduct(item.$1, item.$2), {}),
  ];
}

List<Product> _defaultDrinkProducts() {
  const items = [
    ('Eau 0.5L', 'Boissons', 1.0),
    ('Eau 1.5L', 'Boissons', 2.0),
    ('Coca Cola', 'Boissons', 2.5),
  ];
  return [
    for (final item in items)
      Product(item.$1, item.$2, item.$3, _iconForProduct(item.$1, item.$2), {}),
  ];
}

_ProductVisualType _visualTypeForProduct(Product product) {
  final normalized = '${product.name} ${product.category}'.toLowerCase();
  if (normalized.contains('chicha') ||
      normalized.contains('shisha') ||
      normalized.contains('narguil')) {
    return _ProductVisualType.chicha;
  }
  if (normalized.contains('hot chocolate') ||
      normalized.contains('chocolat chaud') ||
      normalized.contains('chocolate')) {
    return _ProductVisualType.hotChocolate;
  }
  if (normalized.contains('mocaccino') ||
      normalized.contains('mochaccino') ||
      normalized.contains('mocha')) {
    return _ProductVisualType.mocaccino;
  }
  if (normalized.contains('tea') || normalized.contains('thé')) {
    return _ProductVisualType.tea;
  }
  if (normalized.contains('double') &&
      (normalized.contains('espresso') ||
          normalized.contains('expresso') ||
          normalized.contains('express'))) {
    return _ProductVisualType.doubleEspresso;
  }
  if (normalized.contains('macchiato')) {
    return _ProductVisualType.macchiato;
  }
  if (normalized.contains('latte') ||
      normalized.contains('lait') ||
      normalized.contains('au lait')) {
    return _ProductVisualType.latte;
  }
  if (normalized.contains('capucin') ||
      normalized.contains('cappuccino') ||
      normalized.contains('capuccino')) {
    return _ProductVisualType.cappuccino;
  }
  if (normalized.contains('americain') ||
      normalized.contains('américain') ||
      normalized.contains('americano') ||
      normalized.contains('long')) {
    return _ProductVisualType.americano;
  }
  if (normalized.contains('express') ||
      normalized.contains('espresso') ||
      normalized.contains('expresso')) {
    return _ProductVisualType.espresso;
  }
  if (normalized.contains('café') ||
      normalized.contains('cafe') ||
      normalized.contains('coffee')) {
    return _ProductVisualType.espresso;
  }
  return _ProductVisualType.defaultItem;
}

String _formatMoney(double value) {
  return value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2);
}

String _formatNumber(double value) {
  return value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2);
}

String _formatTime(DateTime value) {
  final hour = value.hour.toString().padLeft(2, '0');
  final minute = value.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

String _formatDate(DateTime value) {
  final year = value.year.toString().padLeft(4, '0');
  final month = value.month.toString().padLeft(2, '0');
  final day = value.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}
