import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
      ),
      home: const MenuPage(),
    );
  }
}

// ปุ่มเมนูที่ใช้ซ้ำ
class MenuButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  const MenuButton({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: color.primaryContainer,
          child: Icon(icon, color: color.primary),
        ),
        title: Text(title, style: const TextStyle(fontSize: 16)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          MenuButton(
            icon: Icons.crop_square,
            title: "คำนวณพื้นที่สี่เหลี่ยม",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Calculate1Page()),
              );
            },
          ),
          MenuButton(
            icon: Icons.thermostat,
            title: "แปลงแรงคินเป็นเซลเซียส",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Calculate2Page()),
              );
            },
          ),
        ],
      ),
    );
  }
}

// กล่องแสดงผลลัพธ์ที่ใช้ซ้ำ
class ResultCard extends StatelessWidget {
  final String detail;
  final String result;
  const ResultCard({super.key, required this.detail, required this.result});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Card(
      color: color.primaryContainer,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(detail, style: TextStyle(color: color.onPrimaryContainer)),
            const SizedBox(height: 8),
            Text(
              result,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ช่องกรอกตัวเลขที่ใช้ซ้ำ
class NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  const NumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
    );
  }
}

// หน้าคำนวณ 1
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  // พื้นที่สี่เหลี่ยม = กว้าง x ยาว
  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0;
  double w = 0;
  double l = 0;

  void calculate() {
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;

    setState(() {
      area = w * l;
    });
  }

  @override
  void dispose() {
    widthController.dispose();
    lengthController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณพื้นที่สี่เหลี่ยม')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ResultCard(
            detail: "กว้าง $w เมตร ยาว $l เมตร",
            result: "พื้นที่ = $area ตารางเมตร",
          ),
          const SizedBox(height: 20),
          NumberField(
            controller: widthController,
            label: "กว้าง (เมตร)",
            icon: Icons.swap_horiz,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: lengthController,
            label: "ยาว (เมตร)",
            icon: Icons.swap_vert,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: const Text("คำนวณ"),
          ),
        ],
      ),
    );
  }
}

// หน้าคำนวณ 2
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});
  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  // เซลเซียส = 5/9 x (แรงคิน - 491.67)
  final rController = TextEditingController();

  double C = 0;
  double R = 0;

  void calculate() {
    R = double.tryParse(rController.text) ?? 0;

    setState(() {
      C = 5 / 9 * (R - 491.67);
    });
  }

  @override
  void dispose() {
    rController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('แปลงแรงคินเป็นเซลเซียส')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ResultCard(
            detail: "แรงคิน $R °R",
            result: "เซลเซียส = ${C.toStringAsFixed(2)} °C",
          ),
          const SizedBox(height: 20),
          NumberField(
            controller: rController,
            label: "แรงคิน (องศา)",
            icon: Icons.thermostat,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: const Text("คำนวณ"),
          ),
        ],
      ),
    );
  }
}
