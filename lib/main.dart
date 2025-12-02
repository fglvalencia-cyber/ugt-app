import 'package:flutter/material.dart';

void main() => runApp(const UGTApp());

class UGTApp extends StatelessWidget {
  const UGTApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Salarial UGT',
      theme: ThemeData(
        primaryColor: Color(0xFFE50019),
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFFE50019)),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const SalaryInputScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE50019),
      body: Center(
        child: Image.asset('assets/icon.png', width: 150),
      ),
    );
  }
}

class SalaryInputScreen extends StatefulWidget {
  const SalaryInputScreen({super.key});
  @override
  State<SalaryInputScreen> createState() => _SalaryInputScreenState();
}

class _SalaryInputScreenState extends State<SalaryInputScreen> {
  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFFE50019), title: const Text('Calculadora Salarial UGT')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text("Introduce tu sueldo mensual:", style: TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(border: OutlineInputBorder(), labelText: "Sueldo mensual"),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE50019), padding: const EdgeInsets.all(16)),
              onPressed: () {
                final sueldo = double.tryParse(_controller.text) ?? 0;
                Navigator.push(context, MaterialPageRoute(builder: (_) => ResultsScreen(sueldo: sueldo)));
              },
              child: const Text("CALCULAR", style: TextStyle(fontSize: 20, color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}

class ResultsScreen extends StatelessWidget {
  final double sueldo;
  const ResultsScreen({super.key, required this.sueldo});

  Widget section(String title, List<Widget> children) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFE50019))),
          const SizedBox(height: 10),
          ...children
        ],
      );

  Widget item(String label, double value) =>
      Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Text("$label: ${value.toStringAsFixed(2)} €", style: const TextStyle(fontSize: 18)));

  @override
  Widget build(BuildContext context) {
    final sueldo2025 = sueldo * 1.025;
    final atrasos2025 = (sueldo2025 - sueldo) * 14;
    final sueldo2026 = sueldo2025 * 1.015;
    final sueldo2027 = sueldo2026 * 1.045;
    final sueldo2027Extra = sueldo2027 * 1.005;
    final atrasos2026 = (sueldo2027Extra - sueldo2027) * 14;
    final sueldo2028 = sueldo2027Extra * 1.02;
    final incrementoTotal = sueldo2028 - sueldo;

    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFFE50019), title: const Text("Resultados")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            section("2025", [item("Subida 2025", sueldo2025), item("Atrasos 2025", atrasos2025)]),
            section("2026", [item("Subida 2026", sueldo2026)]),
            section("2027", [
              item("Subida 2027", sueldo2027),
              item("Subida adicional 2027", sueldo2027Extra),
              item("Atrasos 2026", atrasos2026)
            ]),
            section("2028", [item("Subida 2028", sueldo2028)]),
            section("Incremento total 2025–2028", [item("Incremento total", incrementoTotal)]),
          ],
        ),
      ),
    );
  }
}
