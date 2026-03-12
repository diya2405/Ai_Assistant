import "dart:convert";
import "dart:developer";

import "package:http/http.dart";

class APIs{

    Future<List<String>> searchAiImage(String prompt) async {
      try{

        final res = await get(Uri.parse("https://lexica.art/api/v1/search?q=$prompt"));

        final data = jsonDecode(res.body);

        return List.from(data['images']).map((e) => e['src'].toString()).toList();
      }
      catch (e){
        log('SearchAiImage: $e');
        return [];
      }
    }
  }