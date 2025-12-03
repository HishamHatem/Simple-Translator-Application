import 'dart:convert';

import 'package:depi_test_2/trans.dart';
import 'package:dio/dio.dart';

class TranslationResult {
  final String translatedText;
  final List<Match> matches;

  TranslationResult(this.translatedText, this.matches);
}

class TransServer {
  Future<TranslationResult> translate(
    String text,
    String fromLang,
    String toLang,
  ) async {
    final url =
        'https://api.mymemory.translated.net/get?q=$text&langpair=$fromLang|$toLang';
    final dio = Dio();
    final resp = await dio.get(url);

    if (resp.statusCode == 200) {
      if (resp.data['Error'] != null) {
        print(resp.data['Error']);
        return TranslationResult('No data', []);
      }
      final t = translateModelFromJson(json.encode(resp.data));
      final translatedText = t.responseData.translatedText;
      print('before condition');
      print(resp.data['matches']);
      // Extract matches into list of strings
      List<Match> matchesList = [];
      if (resp.data['matches'] != null && resp.data['matches'] is List) {
        matchesList = List<Match>.from(
          resp.data['matches'].map((x) => Match.fromJson(x)),
        );
        print('after condition');
        for (int i = 0; i < matchesList.length; i++) {
          print(
            'Match $i: ${matchesList[i].translation}, Score: ${matchesList[i].match}',
          );
        }
      }

      return TranslationResult(translatedText, matchesList);
    } else {
      return TranslationResult('No data', []);
    }
  }
}
