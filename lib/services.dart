import 'package:flutter/foundation.dart';
import 'models.dart';


// =====================================================================
// 🔐 SERVICIO DE USUARIOS (LOGIN / REGISTER)
// =====================================================================
class UserService extends ChangeNotifier {
  static final UserService instance = UserService._private();
  UserService._private();

  final List<Usuario> _users = [
    Usuario(username: "asesor", password: "1234", nombreCompleto: "Juan Pérez"),
  ];

  Usuario? _currentUser;
  Usuario? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));

    try {
      final found = _users.firstWhere((u) => u.username == username && u.password == password);
      _currentUser = found;
      notifyListeners();
      return true;
    } catch (_) {
      _currentUser = null;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(String username, String password) async {
    if (_users.any((u) => u.username == username)) return false;

    final newUser = Usuario(
      username: username,
      password: password,
      nombreCompleto: username,
    );

    _users.add(newUser);
    _currentUser = newUser;
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}




// =====================================================================
// 👥 SERVICIO DE CLIENTES
// =====================================================================
class ClienteService extends ChangeNotifier {
  static final ClienteService instance = ClienteService._private();
  ClienteService._private();

  final List<Cliente> _clientes = [];

  List<Cliente> getAll() => List.unmodifiable(_clientes);

  void add(Cliente c) {
    _clientes.add(c);
    notifyListeners();
  }

  void update(int index, Cliente nuevo) {
    if (index < 0 || index >= _clientes.length) return;
    _clientes[index] = nuevo;
    notifyListeners();
  }

  void delete(int index) {
    if (index < 0 || index >= _clientes.length) return;
    _clientes.removeAt(index);
    notifyListeners();
  }
}



// =====================================================================
// 🧾 SERVICIO DE SOLICITUDES
// =====================================================================
class SolicitudService extends ChangeNotifier {
  static final SolicitudService instance = SolicitudService._private();
  SolicitudService._private();

  final List<Solicitud> _solicitudes = [];

  List<Solicitud> getAll() => List.unmodifiable(_solicitudes);

  void add(Solicitud s) {
    _solicitudes.add(s);
    notifyListeners();
  }

  void update(int index, Solicitud nueva) {
    if (index < 0 || index >= _solicitudes.length) return;
    _solicitudes[index] = nueva;
    notifyListeners();
  }

  void refresh() => notifyListeners();
}




// =====================================================================
// 💵 SERVICIO DE PAGOS
// =====================================================================
class PagoService extends ChangeNotifier {
  static final PagoService instance = PagoService._private();
  PagoService._private();

  final List<Pago> _pagos = [];

  List<Pago> getAll() => List.unmodifiable(_pagos);

  void add(Pago p) {
    _pagos.add(p);
    notifyListeners();
  }

  void delete(int index) {
    if (index < 0 || index >= _pagos.length) return;
    _pagos.removeAt(index);
    notifyListeners();
  }
}



// =====================================================================
// 🏦 SERVICIO DE AHORROS
// =====================================================================
class AhorroService extends ChangeNotifier {
  static final AhorroService instance = AhorroService._private();
  AhorroService._private();

  final List<Ahorro> _cuentas = [];

  List<Ahorro> getAll() => List.unmodifiable(_cuentas);

  void add(Ahorro c) {
    _cuentas.add(c);
    notifyListeners();
  }

  void update(int index, Ahorro nueva) {
    if (index < 0 || index >= _cuentas.length) return;
    _cuentas[index] = nueva;
    notifyListeners();
  }

  void delete(int index) {
    if (index < 0 || index >= _cuentas.length) return;
    _cuentas.removeAt(index);
    notifyListeners();
  }
}



// =====================================================================
// 🛠️ SERVICIO DE SOPORTE
// =====================================================================
class SoporteService extends ChangeNotifier {
  static final SoporteService instance = SoporteService._private();
  SoporteService._private();

  final List<TicketSoporte> _tickets = [];

  List<TicketSoporte> getAll() => List.unmodifiable(_tickets);

  void add(TicketSoporte t) {
    _tickets.add(t);
    notifyListeners();
  }

  void update(int index, TicketSoporte nuevo) {
    if (index < 0 || index >= _tickets.length) return;
    _tickets[index] = nuevo;
    notifyListeners();
  }

  void delete(int index) {
    if (index < 0 || index >= _tickets.length) return;
    _tickets.removeAt(index);
    notifyListeners();
  }

}

