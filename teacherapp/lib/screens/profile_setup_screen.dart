import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dashboard_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final aadharCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final schoolCtrl = TextEditingController();
  final locationCtrl = TextEditingController();

  File? profileImage;

  late AnimationController _controller;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    nameCtrl.dispose();
    emailCtrl.dispose();
    aadharCtrl.dispose();
    phoneCtrl.dispose();
    schoolCtrl.dispose();
    locationCtrl.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => profileImage = File(picked.path));
    }
  }

  void submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFFDE7), Color(0xFFFFCDD2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SlideTransition(
            position: _slideAnim,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Icon(
                      Icons.school,
                      size: 60,
                      color: Color(0xFFD32F2F),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Teacher Profile Setup",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFD32F2F),
                      ),
                    ),
                    const SizedBox(height: 20),

                    /// Profile Image
                    GestureDetector(
                      onTap: pickImage,
                      child: CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.yellow.shade100,
                        backgroundImage: profileImage != null
                            ? FileImage(profileImage!)
                            : null,
                        child: profileImage == null
                            ? const Icon(
                                Icons.camera_alt,
                                size: 30,
                                color: Color(0xFFD32F2F),
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 25),

                    _field("Name", nameCtrl),
                    _field(
                      "Email ID",
                      emailCtrl,
                      validator: (v) =>
                          v!.contains("@") ? null : "Enter valid email",
                    ),
                    _field(
                      "Aadhar Number",
                      aadharCtrl,
                      keyboard: TextInputType.number,
                      maxLength: 12,
                      validator: (v) =>
                          v!.length == 12 ? null : "12-digit Aadhar required",
                    ),
                    _field(
                      "Phone Number",
                      phoneCtrl,
                      keyboard: TextInputType.number,
                      maxLength: 10,
                      validator: (v) =>
                          v!.length == 10 ? null : "Enter valid phone number",
                    ),
                    _field("School Name", schoolCtrl),

                    /// Location Field
                    TextFormField(
                      controller: locationCtrl,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "School Location",
                        prefixIcon: const Icon(Icons.location_on),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.map),
                          onPressed: () {
                            setState(() {
                              locationCtrl.text = "Location Selected";
                            });
                          },
                        ),
                      ),
                      validator: (v) =>
                          v == null || v.isEmpty ? "Location required" : null,
                    ),

                    const SizedBox(height: 30),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD32F2F),
                        minimumSize: const Size(double.infinity, 52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: submit,
                      child: const Text(
                        "Save & Continue",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    String? Function(String?)? validator,
    TextInputType keyboard = TextInputType.text,
    int? maxLength,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        maxLength: maxLength,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.edit),
        ),
        validator: (v) =>
            v == null || v.isEmpty ? "$label is required" : validator?.call(v),
      ),
    );
  }
}
