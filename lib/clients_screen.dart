import 'package:flutter/material.dart';
import 'models.dart';
import 'services.dart';
import 'detalle_cliente_screen.dart';

class ClientsScreen extends StatefulWidget {
  const ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  final _dniCtrl = TextEditingController();
  final _nombreCtrl = TextEditingController();
  final _contactoCtrl = TextEditingController();
  final _direccionCtrl = TextEditingController();
  final _searchCtrl = TextEditingController();

  List<Cliente> _filteredClientes = [];

  @override
  void initState() {
    super.initState();
    _filteredClientes = ClienteService.instance.getAll();
    _searchCtrl.addListener(_filtrarLista);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _filtrarLista() {
    final query = _searchCtrl.text.toLowerCase();
    final clientes = ClienteService.instance.getAll();

    setState(() {
      _filteredClientes = clientes.where((c) {
        return c.nombre.toLowerCase().contains(query) ||
            c.dni.contains(query) ||
            (c.contacto?.contains(query) ?? false);
      }).toList();
    });
  }

  void _addClient() {
    final dni = _dniCtrl.text.trim();
    final nombre = _nombreCtrl.text.trim();
    final contacto = _contactoCtrl.text.trim();
    final direccion = _direccionCtrl.text.trim();

    if (dni.length != 8 || int.tryParse(dni) == null) {
      _msg("El DNI debe tener 8 dígitos numéricos.");
      return;
    }

    if (nombre.length < 3 || RegExp(r'[0-9]').hasMatch(nombre)) {
      _msg("El nombre debe tener mínimo 3 letras y no contener números.");
      return;
    }

    if (contacto.isNotEmpty && (contacto.length < 9 || int.tryParse(contacto) == null)) {
      _msg("El número de contacto debe tener 9 dígitos.");
      return;
    }

    if (ClienteService.instance.getAll().any((c) => c.dni == dni)) {
      _msg("Ya existe un cliente registrado con ese DNI.");
      return;
    }

    ClienteService.instance.add(
      Cliente(
        dni: dni,
        nombre: nombre,
        contacto: contacto.isEmpty ? null : contacto,
        direccion: direccion.isEmpty ? null : direccion,
      ),
    );

    _dniCtrl.clear();
    _nombreCtrl.clear();
    _contactoCtrl.clear();
    _direccionCtrl.clear();

    _filtrarLista();
    _msg("Cliente registrado con éxito.", type: true);
  }

  void _msg(String text, {bool type = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: type ? Colors.green : Colors.redAccent,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Gestión de Clientes"),
        backgroundColor: const Color(0xFF0A1D57),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            // -------------------------------- BUSCADOR ---------------------------------
            TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Buscar por nombre, DNI o teléfono...",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(25)),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 18),

            // ------------------------------ FORMULARIO CLIENTE --------------------------
            ExpansionTile(
              title: const Text("Agregar nuevo cliente", style: TextStyle(fontWeight: FontWeight.bold)),
              childrenPadding: const EdgeInsets.all(12),
              children: [
                TextField(
                  controller: _dniCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "DNI", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _nombreCtrl,
                  decoration: const InputDecoration(labelText: "Nombre Completo", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _contactoCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Contacto (Opcional)", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _direccionCtrl,
                  decoration: const InputDecoration(labelText: "Dirección (Opcional)", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text("Registrar Cliente"),
                    onPressed: _addClient,
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0A1D57)),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // ------------------------------ LISTA DE CLIENTES ---------------------------
            Expanded(
              child: _filteredClientes.isEmpty
                  ? const Center(
                      child: Text("No se encontraron clientes",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    )
                  : ListView.builder(
                      itemCount: _filteredClientes.length,
                      itemBuilder: (_, i) {
                        final c = _filteredClientes[i];
                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.person, color: Color(0xFF0A1D57)),
                            title: Text(c.nombre),
                            subtitle:
                                Text("DNI: ${c.dni}${c.contacto != null ? " • Tel: ${c.contacto}" : ""}"),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => DetalleClienteScreen(cliente: c)),
                              ).then((_) => _filtrarLista());
                            },
                          ),
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}
