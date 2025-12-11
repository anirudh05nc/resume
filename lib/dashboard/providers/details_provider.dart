import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'details_provider.g.dart';

const String name = 'Anirudh';
const String url = "https://expressjs-api-resume-random.onrender.com/resume?name=${name}";
// const String url = "http://10.0.2.2:8000";

@riverpod
class Details extends _$Details{

  @override
  Future<Map<String, dynamic>> build() async{
    return await fetchDetails();
  }

  Future<Map<String, dynamic>> fetchDetails() async{
    final uri = Uri.parse(url);

    state = const AsyncValue.loading();
    try{
      final response = await http.get(uri);
      if(response.statusCode == 200){
        final Map<String, dynamic> data = jsonDecode(response.body);
        state = AsyncValue.data(data);
        return data;
      }else{
        final error = {'error' : 'Status Cody: ${response.statusCode}'};
        state = AsyncValue.error(error, StackTrace.current);
        return error;
      }
    }catch (e, st){
      final error = {'error' : 'Exception : $e'};
      state = AsyncValue.error(error,st);
      return error;
    }
  }
}