import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminProfilePage extends StatefulWidget {
  const AdminProfilePage({super.key});

  @override
  State<AdminProfilePage> createState() => _AdminProfilePageState();
}

class _AdminProfilePageState extends State<AdminProfilePage> {
  String? profileImage;
  bool showImageOptions = false;

  String name = 'Administrador';
  String email = 'admin@bionatural.com';
  String phone = '+57 301 234 5678';
  String role = 'Super Administrador';

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      profileImage = prefs.getString('adminProfileImage');
      name = prefs.getString('adminName') ?? name;
      email = prefs.getString('adminEmail') ?? email;
      phone = prefs.getString('adminPhone') ?? phone;
      role = prefs.getString('adminRole') ?? role;
    });
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString('adminProfileImage', image.path);
      setState(() {
        profileImage = image.path;
        showImageOptions = false;
      });
    }
  }

  Future<void> removeImage() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('adminProfileImage');
    setState(() {
      profileImage = null;
      showImageOptions = false;
    });
  }

  void openEditDialog() {
    final nameCtrl = TextEditingController(text: name);
    final emailCtrl = TextEditingController(text: email);
    final phoneCtrl = TextEditingController(text: phone);
    final roleCtrl = TextEditingController(text: role);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Editar Perfil'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _input('Nombre', nameCtrl),
              _input('Email', emailCtrl),
              _input('Teléfono', phoneCtrl),
              _input('Rol', roleCtrl),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              setState(() {
                name = nameCtrl.text;
                email = emailCtrl.text;
                phone = phoneCtrl.text;
                role = roleCtrl.text;
              });

              saveProfile();
              Navigator.pop(context);
            },
            child: const Text('Guardar Cambios'),
          ),
        ],
      ),
    );
  }

  Future<void> saveProfile() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('adminName', name);
    prefs.setString('adminEmail', email);
    prefs.setString('adminPhone', phone);
    prefs.setString('adminRole', role);
  }

  Widget _input(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }

  Widget infoTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.grey.shade700),
      ),
      title: Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      subtitle: Text(value),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pushReplacementNamed(context, '/AdminDashboard'),
        ),
        title: const Text('Mi Perfil', style: TextStyle(color: Colors.black)),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Avatar
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 48,
                        backgroundColor: const Color(0xFF10B981).withOpacity(0.1),
                        backgroundImage:
                            profileImage != null ? FileImage(File(profileImage!)) : null,
                        child: profileImage == null
                            ? Text(name[0],
                                style: const TextStyle(fontSize: 32, color: Color(0xFF10B981)))
                            : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: InkWell(
                          onTap: () => setState(() => showImageOptions = !showImageOptions),
                          child: const CircleAvatar(
                            radius: 16,
                            backgroundColor: const Color(0xFF10B981),
                            child: Icon(Icons.camera_alt, size: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),

                  if (showImageOptions) ...[
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: pickImage,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Subir / Cambiar foto'),
                    ),
                    if (profileImage != null)
                      TextButton(
                        onPressed: removeImage,
                        child: const Text(
                          'Eliminar foto',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                  ],

                  const SizedBox(height: 12),
                  Text(name, style: const TextStyle(fontSize: 18)),
                  Text(role, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                infoTile(Icons.person, 'Nombre', name),
                infoTile(Icons.mail, 'Email', email),
                infoTile(Icons.phone, 'Teléfono', phone),
                infoTile(Icons.shield, 'Rol', role),
              ],
            ),
          ),

          const SizedBox(height: 20),

          OutlinedButton.icon(
            onPressed: openEditDialog,
            icon: const Icon(Icons.edit),
            label: const Text('Editar Perfil'),
          ),

          const SizedBox(height: 10),

          // 🔥 BOTÓN DE CERRAR SESIÓN FUNCIONAL 🔥
          OutlinedButton.icon(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear(); // ← Cierra la sesión completamente

              Navigator.pushNamedAndRemoveUntil(
                context,
                '/LoginScreen',
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout, color: Colors.red),
            label: const Text('Cerrar Sesión', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: const Color(0xFF10B981),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.shield), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
        onTap: (i) {
          if (i == 0) {
            Navigator.pushReplacementNamed(context, '/AdminDashboard');
          }
        },
      ),
    );
  }
}
