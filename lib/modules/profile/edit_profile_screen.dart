import 'package:flutter/material.dart';
import '../../core/colors.dart';
import 'widgets/avatar_widget.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = "Tomas Coder";
  String email = "tomas.coder@email.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Editar perfil'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 24),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Center(
                child: AvatarWidget(
                  avatarAsset: "assets/avatar.png",
                  radius: 48,
                ),
              ),
              const SizedBox(height: 22),
              TextFormField(
                initialValue: name,
                decoration: const InputDecoration(
                  labelText: "Nombre",
                  border: OutlineInputBorder(),
                ),
                onSaved: (val) => name = val ?? name,
                validator: (val) =>
                    val == null || val.isEmpty ? "Ingresa tu nombre" : null,
              ),
              const SizedBox(height: 18),
              TextFormField(
                initialValue: email,
                decoration: const InputDecoration(
                  labelText: "Correo",
                  border: OutlineInputBorder(),
                ),
                onSaved: (val) => email = val ?? email,
                validator: (val) => val == null || !val.contains('@')
                    ? "Correo inválido"
                    : null,
              ),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text("Guardar cambios"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.primaryForeground,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Perfil actualizado")),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
