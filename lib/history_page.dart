import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import 'hive_trans.dart';

class HistoryPage extends StatefulWidget {
  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  var translations = <HiveTrans>[].obs;

  @override
  void initState() {
    super.initState();
    loadTranslations();
  }

  void loadTranslations() async {
    final box = await Hive.openLazyBox<HiveTrans>('lazy_table');
    final length = await box.length;
    List<HiveTrans> loaded = [];
    for (int i = 0; i < length; i++) {
      final item = await box.getAt(i);
      if (item != null) loaded.add(item);
    }
    translations.assignAll(loaded);
  }

  void clearTranslations() async {
    final box = Hive.lazyBox<HiveTrans>('lazy_table');
    await box.clear();
    translations.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('History'),
        actions: [
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () async {
              final del = await Get.defaultDialog<bool>(
                title: 'Confirm Delete',
                content: Text('Delete all translation history?'),
                onConfirm: () => Get.back(result: true),
                onCancel: () => Get.back(result: false),
              );
              if (del == true) clearTranslations();
            },
          ),
        ],
      ),
      body: Obx(() {
        if (translations.isEmpty) {
          return Center(child: Text('No translations saved.'));
        }
        return ListView.builder(
          itemCount: translations.length,
          itemBuilder: (context, index) {
            final item = translations[index];
            final matchesList = jsonDecode(item.matchesJson) as List<dynamic>;

            return ExpansionTile(
              title: Text('${item.originalText} → ${item.translatedText}'),
              subtitle: Text('${item.fromLang} → ${item.toLang}'),
              children: [
                ...matchesList.map(
                  (match) => ListTile(
                    title: Text('Segment: ${match['segment']}'),
                    subtitle: Text(
                      'Translation: ${match['translation']}\nID: ${match['id']}',
                    ),
                  ),
                ),
              ],
            );
          },
        );
      }),
    );
  }
}
