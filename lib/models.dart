// MODELS — versión actualizada con montoPagado listo para Dashboard

class Usuario {
  final String username;
  final String password;
  final String nombreCompleto;

  Usuario({
    required this.username,
    required this.password,
    required this.nombreCompleto,
  });
}

// --- CLIENTE ---
class Cliente {
  final String dni;
  final String nombre;
  final String? contacto;
  final String? direccion;

  Cliente({
    required this.dni,
    required this.nombre,
    this.contacto,
    this.direccion,
  });
}

// --- SOLICITUD ---
class Solicitud {
  final String id;
  final String dniCliente;
  final String nombreCliente;
  final String estado; // Pendiente | Aprobada | Rechazada
  final double monto;
  double montoPagado; // NUEVO campo

  Solicitud({
    required this.id,
    required this.dniCliente,
    required this.nombreCliente,
    required this.estado,
    required this.monto,
    this.montoPagado = 0.0,
  });
}

// --- PAGO ---
class Pago {
  final String id;
  final String idSolicitud;
  final double monto;
  final DateTime fecha;

  Pago({
    required this.id,
    required this.idSolicitud,
    required this.monto,
    required this.fecha,
  });
}

// --- AHORRO ---
class Ahorro {
  final String id;
  final double monto;
  final DateTime fecha;

  Ahorro({
    required this.id,
    required this.monto,
    required this.fecha,
  });
}

// --- SOPORTE ---
class TicketSoporte {
  final String id;
  final String mensaje;
  final DateTime fecha;
  final String? estado;

  TicketSoporte({
    required this.id,
    required this.mensaje,
    required this.fecha,
    this.estado,
  });
}

class Asesoria {
  final String id;
  final String mensaje;
  final DateTime fecha;
  final String? estado;

  Asesoria({
    required this.id,
    required this.mensaje,
    required this.fecha,
    this.estado,
  });

  TicketSoporte toTicketSoporte() {
    return TicketSoporte(id: id, mensaje: mensaje, fecha: fecha, estado: estado);
  }

  factory Asesoria.fromTicket(TicketSoporte t) {
    return Asesoria(id: t.id, mensaje: t.mensaje, fecha: t.fecha, estado: t.estado);
  }
}
