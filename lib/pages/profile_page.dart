import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:login_app/services/storage_service.dart';
import 'package:login_app/pages/login_page.dart'; // Asegúrate de importar LoginPage

class ProfilePage extends StatefulWidget {
  final String username;

  const ProfilePage({super.key, required this.username});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String name = "Nombre de Usuario";
  String email = "correo@ejemplo.com";
  String bio = "Aquí va una breve descripción del usuario.";
  String? imagePath;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    // CORRECCIÓN: Usar await para obtener los valores
    final loadedName = await StorageService.getString("name");
    final loadedEmail = await StorageService.getString("email");
    final loadedBio = await StorageService.getString("bio");
    final loadedImagePath = await StorageService.getString("imagePath");

    setState(() {
      name = loadedName ?? name;
      email = loadedEmail ?? email;
      bio = loadedBio ?? bio;
      imagePath = loadedImagePath;
    });
  }

  Future<void> _saveProfile(String key, String value) async {
    await StorageService.setString(key, value);
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        imagePath = pickedFile.path;
      });
      _saveProfile("imagePath", pickedFile.path);
    }
  }

  void _editField(String field, String currentValue, Function(String) onSave, String key) {
    final controller = TextEditingController(text: currentValue);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Editar $field"),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              final newValue = controller.text;
              onSave(newValue);
              _saveProfile(key, newValue);
              Navigator.pop(context);
            },
            child: const Text("Guardar"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Perfil de Usuario"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                // CORRECCIÓN: Quitar const del constructor
                MaterialPageRoute(builder: (context) => LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: imagePath != null
                        ? FileImage(File(imagePath!))
                        : const AssetImage("assets/avatar.png") as ImageProvider,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: IconButton(
                        icon: const Icon(Icons.camera_alt, color: Colors.white),
                        onPressed: _pickImage,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text(name),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editField("Nombre", name, (v) => setState(() => name = v), "name"),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.email),
                title: Text(email),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editField("Correo", email, (v) => setState(() => email = v), "email"),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.info),
                title: Text(bio),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editField("Biografía", bio, (v) => setState(() => bio = v), "bio"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}