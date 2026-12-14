import 'package:flutter/material.dart';

void main() {
  runApp(const PetCareApp());
}

const Color pink = Color(0xFFE87991);
const Color softPink = Color(0xFFFFF1F3);
const Color darkText = Color(0xFF493B3B);

class PetCareApp extends StatelessWidget {
  const PetCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PetCare',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF8F8),
        colorScheme: ColorScheme.fromSeed(seedColor: pink),
      ),
      home: const LoginPage(),
    );
  }
}

// HALAMAN LOGIN
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const Icon(Icons.pets, size: 75, color: pink),
              const SizedBox(height: 10),
              const Text(
                'PetCare',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: pink,
                ),
              ),
              const Text('Pet Grooming & Care Management'),
              const SizedBox(height: 40),
              const Text(
                'Selamat Datang!',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 8),
              const Text('Masuk untuk melanjutkan'),
              const SizedBox(height: 30),
              const PetField(hint: 'Email', icon: Icons.email_outlined),
              const SizedBox(height: 16),
              const PetField(
                hint: 'Password',
                icon: Icons.lock_outline,
                password: true,
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pink,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Login akan dihubungkan ke Firebase.'),
                      ),
                    );
                  },
                  child: const Text('Masuk'),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Belum punya akun? '),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const RegisterPage()),
                      );
                    },
                    child: const Text(
                      'Daftar di sini',
                      style: TextStyle(
                        color: pink,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Care for your lovely pets 🐾',
                style: TextStyle(color: Color(0xFFB69A9A)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// HALAMAN REGISTRASI
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  String selectedRole = 'Pelanggan';

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void register() {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        phoneController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Semua kolom harus diisi!')));
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Form registrasi berhasil diperiksa.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: softPink,
        title: const Text('Daftar Akun', style: TextStyle(color: darkText)),
        iconTheme: const IconThemeData(color: darkText),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    const Icon(Icons.pets, color: pink, size: 65),
                    const SizedBox(height: 8),
                    const Text(
                      'Buat Akun PetCare',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: pink,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text('Daftar untuk mulai menggunakan PetCare'),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              const Text(
                'Nama Lengkap',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              PetInput(
                controller: nameController,
                hint: 'Masukkan nama lengkap',
                icon: Icons.person_outline,
              ),

              const SizedBox(height: 18),
              const Text(
                'Email',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              PetInput(
                controller: emailController,
                hint: 'Masukkan email',
                icon: Icons.email_outlined,
              ),

              const SizedBox(height: 18),
              const Text(
                'Nomor HP',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              PetInput(
                controller: phoneController,
                hint: 'Masukkan nomor HP',
                icon: Icons.phone_outlined,
                number: true,
              ),

              const SizedBox(height: 18),
              const Text(
                'Password',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              PetInput(
                controller: passwordController,
                hint: 'Buat password',
                icon: Icons.lock_outline,
                password: true,
              ),

              const SizedBox(height: 18),
              const Text(
                'Daftar Sebagai',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: selectedRole,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.people_outline, color: pink),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Pelanggan',
                    child: Text('Pelanggan'),
                  ),
                  DropdownMenuItem(
                    value: 'Pemilik Pet Shop',
                    child: Text('Pemilik Pet Shop'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedRole = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Daftar Sekarang',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Sudah punya akun? Masuk',
                    style: TextStyle(color: pink),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// WIDGET INPUT UNTUK LOGIN
class PetField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool password;

  const PetField({
    super.key,
    required this.hint,
    required this.icon,
    this.password = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: password,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: pink),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

// WIDGET INPUT UNTUK REGISTRASI
class PetInput extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool password;
  final bool number;

  const PetInput({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.password = false,
    this.number = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: password,
      keyboardType: number ? TextInputType.phone : TextInputType.text,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: pink),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
