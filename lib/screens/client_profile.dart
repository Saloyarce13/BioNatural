import 'dart:io';
// import 'dart:convert'; // eliminado (no usado)
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Enum equivalente a Screen en React
enum Screen {
  catalog,
  orderHistory,
  clientProfile,
  cart,
  login,
}

class ClientProfileScreen extends StatefulWidget {
  final Function(Screen) onNavigate;

  const ClientProfileScreen({super.key, required this.onNavigate});

  @override
  State<ClientProfileScreen> createState() => _ClientProfileScreenState();
}

class _ClientProfileScreenState extends State<ClientProfileScreen> {
  File? profileImage;

  bool isEditingImage = false;

  String name = 'Juan Pérez';
  String email = 'cliente@bionatural.com';
  String phone = '+57 312 456 7890';
  String address = 'Calle 72 #10-34, Bogotá, Colombia';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  /// =======================
  /// CARGAR DATOS GUARDADOS
  /// =======================
  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();

    final imagePath = prefs.getString('profileImage');
    if (imagePath != null) {
      profileImage = File(imagePath);
    }

    name = prefs.getString('name') ?? name;
    email = prefs.getString('email') ?? email;
    phone = prefs.getString('phone') ?? phone;
    address = prefs.getString('address') ?? address;

    setState(() {});
  }

  /// =======================
  /// GUARDAR DATOS
  /// =======================
  Future<void> _saveProfile() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('name', name);
    await prefs.setString('email', email);
    await prefs.setString('phone', phone);
    await prefs.setString('address', address);

    if (profileImage != null) {
      await prefs.setString('profileImage', profileImage!.path);
    }

    setState(() {});
  }

  /// =======================
  /// PICK IMAGE
  /// =======================
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        profileImage = File(image.path);
        isEditingImage = false;
      });
      _saveProfile();
    }
  }

  /// =======================
  /// EDIT PROFILE MODAL
  /// =======================
  void _editProfileDialog() {
    final nameCtrl = TextEditingController(text: name);
    final emailCtrl = TextEditingController(text: email);
    final phoneCtrl = TextEditingController(text: phone);
    final addressCtrl = TextEditingController(text: address);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Editar Perfil'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Nombre')),
              TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
              TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Teléfono')),
              TextField(controller: addressCtrl, decoration: const InputDecoration(labelText: 'Dirección')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              setState(() {
                name = nameCtrl.text;
                email = emailCtrl.text;
                phone = phoneCtrl.text;
                address = addressCtrl.text;
              });
              _saveProfile();
              Navigator.pop(context);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  /// =======================
  /// UI
  /// =======================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Column(
        children: [
          AppHeader(
            title: 'Mi Perfil',
            onBack: () => widget.onNavigate(Screen.catalog),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                /// PERFIL
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 48,
                              backgroundImage: profileImage != null ? FileImage(profileImage!) : null,
                              child: profileImage == null
                                  ? Text(name.substring(0, 1), style: const TextStyle(fontSize: 32))
                                  : null,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: InkWell(
                                onTap: () {
                                  setState(() => isEditingImage = !isEditingImage);
                                },
                                child: const CircleAvatar(
                                  radius: 18,
                                  backgroundColor: Color(0xFF10B981),
                                  child: Icon(Icons.camera_alt, color: Colors.white, size: 18),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (isEditingImage) ...[
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: _pickImage,
                            icon: const Icon(Icons.photo),
                            label: const Text('Cambiar foto'),
                          ),
                        ],
                        const SizedBox(height: 12),
                        Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const Text('Cliente BioNatural', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                _infoTile(Icons.email, 'Email', email),
                _infoTile(Icons.phone, 'Teléfono', phone),
                _infoTile(Icons.location_on, 'Dirección', address),

                const SizedBox(height: 16),

                ElevatedButton.icon(
                  onPressed: _editProfileDialog,
                  icon: const Icon(Icons.edit),
                  label: const Text('Editar perfil'),
                ),

                const SizedBox(height: 8),

                OutlinedButton.icon(
                  onPressed: () => widget.onNavigate(Screen.login),
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text('Cerrar sesión', style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: ClientBottomNavigation(
        active: Screen.clientProfile,
        onNavigate: widget.onNavigate,
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(label),
        subtitle: Text(value),
      ),
    );
  }
}

/// =======================
/// HEADER
/// =======================
class AppHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;

  const AppHeader({super.key, required this.title, this.onBack});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: onBack != null
          ? IconButton(icon: const Icon(Icons.arrow_back), onPressed: onBack)
          : null,
      title: Row(
        children: [
          const Text('🌿'),
          const SizedBox(width: 8),
          Text(title),
        ],
      ),
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 1,
    );
  }
}

/// =======================
/// BOTTOM NAVIGATION
/// =======================
class ClientBottomNavigation extends StatelessWidget {
  final Screen active;
  final Function(Screen) onNavigate;

  const ClientBottomNavigation({
    super.key,
    required this.active,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _getIndexFromScreen(active),
      onTap: (index) => onNavigate(_getScreenFromIndex(index)),
      selectedItemColor: const Color(0xFF10B981),
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Carrito'),
        BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Pedidos'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
      ],
    );
  }

  /// 🔥 Mapea correctamente cada botón con la pantalla real
  int _getIndexFromScreen(Screen screen) {
    switch (screen) {
      case Screen.catalog:
        return 0;
      case Screen.cart:
        return 1;
      case Screen.orderHistory:
        return 2;
      case Screen.clientProfile:
        return 3;
      default:
        return 0;
    }
  }

  Screen _getScreenFromIndex(int index) {
    switch (index) {
      case 0:
        return Screen.catalog;
      case 1:
        return Screen.cart;
      case 2:
        return Screen.orderHistory;
      case 3:
        return Screen.clientProfile;
      default:
        return Screen.catalog;
    }
  }
}
