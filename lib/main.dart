import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

void main() {
  runApp(const TranslatorApp());
}

class TranslatorApp extends StatelessWidget {
  const TranslatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tamil ↔️ English Translator',
      home: const TranslatorScreen(),
    );
  }
}

class TranslatorScreen extends StatefulWidget {
  const TranslatorScreen({super.key});

  @override
  State<TranslatorScreen> createState() => _TranslatorScreenState();
}

class _TranslatorScreenState extends State<TranslatorScreen> {
  final TextEditingController controller = TextEditingController();
  final translator = GoogleTranslator();

  String result = "";
  bool tamilToEnglish = false;

  Future<void> translateText() async {
    if (controller.text.trim().isEmpty) {
      setState(() {
        result = "Please enter text";
      });
      return;
    }

    try {
      var translation = await translator.translate(
        controller.text,
        to: tamilToEnglish ? 'en' : 'ta',
      );

      setState(() {
        result = translation.text;
      });
    } catch (e) {
      setState(() {
        result = "Translation failed";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tamil ↔️ English Translator"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SwitchListTile(
              title: Text(
                tamilToEnglish
                    ? "Tamil → English"
                    : "English → Tamil",
              ),
              value: tamilToEnglish,
              onChanged: (value) {
                setState(() {
                  tamilToEnglish = value;
                  controller.clear();
                  result = "";
                });
              },
            ),
            const SizedBox(height: 10),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: tamilToEnglish
                    ? "தமிழில் உள்ளிடவும்"
                    : "Enter English text",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: translateText,
              child: const Text("Translate"),
            ),
            const SizedBox(height: 20),
            Text(
              result,
              style: const TextStyle(fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}