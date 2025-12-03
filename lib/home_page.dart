import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import 'trans_server.dart';
import 'history_page.dart';
import 'hive_trans.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final textInput = TextEditingController();
  final textOutputController = TextEditingController().obs;

  final fromLanguage = 'en'.obs;
  final toLanguage = 'sp'.obs;

  final List<String> languages = ['en', 'fr', 'it', 'es', 'ar'];
  final server = TransServer();

  @override
  Widget build(BuildContext context) {
    final box = Hive.lazyBox<HiveTrans>('lazy_table');

    List<String> fromOptions = languages
        .where((lang) => lang != toLanguage.value)
        .toList();
    List<String> toOptions = languages
        .where((lang) => lang != fromLanguage.value)
        .toList();

    if (!fromOptions.contains(fromLanguage.value) && fromOptions.isNotEmpty) {
      fromLanguage.value = fromOptions.first;
    }
    if (!toOptions.contains(toLanguage.value) && toOptions.isNotEmpty) {
      toLanguage.value = toOptions.first;
    }

    void swapLanguages() {
      final temp = fromLanguage.value;
      fromLanguage.value = toLanguage.value;
      toLanguage.value = temp;
      (context as Element).markNeedsBuild();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Simple Translator'),
        actions: [
          IconButton(
            icon: Icon(Icons.history),
            onPressed: () {
              Get.to(() => HistoryPage());
            },
            tooltip: 'History',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: fromLanguage.value,
                    items: fromOptions
                        .map(
                          (lang) =>
                              DropdownMenuItem(value: lang, child: Text(lang)),
                        )
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        fromLanguage.value = val;
                        (context as Element).markNeedsBuild();
                      }
                    },
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.swap_horiz),
                  onPressed: swapLanguages,
                  tooltip: 'Swap languages',
                ),
                Expanded(
                  child: DropdownButton<String>(
                    value: toLanguage.value,
                    items: toOptions
                        .map(
                          (lang) =>
                              DropdownMenuItem(value: lang, child: Text(lang)),
                        )
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        toLanguage.value = val;
                        (context as Element).markNeedsBuild();
                      }
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            TextField(
              controller: textInput,
              decoration: InputDecoration(
                labelText: 'Input Text',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                final translated = await server.translate(
                  textInput.text,
                  fromLanguage.value,
                  toLanguage.value,
                );
                textOutputController.value.text = translated.translatedText;

                final matchesJson = jsonEncode(translated.matches);
                final trans = HiveTrans(
                  originalText: textInput.text,
                  translatedText: translated.translatedText,
                  fromLang: fromLanguage.value,
                  toLang: toLanguage.value,
                  matchesJson: matchesJson,
                );

                await box.add(trans);
                print('Saved translation: ${trans.originalText}');
                print('Box length: ${await box.length}');
              },
              child: Text('Translate'),
            ),
            SizedBox(height: 20),

            TextField(
              controller: textOutputController.value,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Translated Text',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
