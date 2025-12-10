import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MaterialApp(home: LoginPage()));
}

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // للتحكم في التيكست فيلد الجديد
  final TextEditingController _firstTextController = TextEditingController();
  final TextEditingController _secondTextController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تسجيل الدخول")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // اسم المستخدم
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(labelText: "اسم المستخدم"),
                inputFormatters: [
                  FilteringTextInputFormatter.deny(RegExp(r'\s')),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "اسم المستخدم مطلوب";
                  }
                  if (RegExp(r'\s').hasMatch(value)) {
                    return "اسم المستخدم لا يقبل الفراغات";
                  }
                  return null;
                },
              ),

              // الإيميل
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: "البريد الإلكتروني"),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "أدخل البريد الإلكتروني";
                  }
                  final pattern = r'^[\w\.-]+@[\w\.-]+\.\w{2,}$';
                  if (!RegExp(pattern).hasMatch(value)) {
                    return "صيغة البريد غير صحيحة";
                  }
                  return null;
                },
              ),

              // كلمة المرور
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: "كلمة المرور"),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "أدخل كلمة المرور";
                  }
                  if (value.length < 6) {
                    return "كلمة المرور يجب أن تكون 6 أحرف على الأقل";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                child: const Text("تسجيل الدخول"),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const WelcomePage()),
                    );
                  }
                },
              ),

              const Divider(height: 40, thickness: 2),

              // TextField الأول
              TextField(
                controller: _firstTextController,
                decoration: const InputDecoration(labelText: "أدخل نص هنا"),
              ),

              // TextField الثاني
              TextField(
                controller: _secondTextController,
                decoration: const InputDecoration(labelText: "النص المنسوخ/المطبوع"),
              ),

              const SizedBox(height: 20),

              // زر الطباعة في TextField الثاني
              ElevatedButton(
                child: const Text("طباعة النص في الثاني"),
                onPressed: () {
                  setState(() {
                    _secondTextController.text = _firstTextController.text;
                  });
                },
              ),

              const SizedBox(height: 10),

              // زر النسخ والطباعة في صفحة جديدة
              ElevatedButton(
                child: const Text("نسخ النص وعرضه في صفحة أخرى"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PrintPage(
                        text: _firstTextController.text,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Text(
          "مرحبا بك",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class PrintPage extends StatelessWidget {
  final String text;
  const PrintPage({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("صفحة الطباعة")),
      body: Center(
        child: Text(
          text.isEmpty ? "لا يوجد نص" : text,
          style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
