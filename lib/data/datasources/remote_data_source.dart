import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/card_model.dart';
import '../../core/error/failures.dart';

abstract class RemoteDataSource {
  Future<List<CardModel>> getCards();
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final http.Client client;

  RemoteDataSourceImpl({required this.client});

  @override
  Future<List<CardModel>> getCards() async {
    print('Fetching data from API: https://api.mocklets.com/p26/mock2');
    final response = await client.get(Uri.parse('https://api.mocklets.com/p26/mock2'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> childList = data['template_properties']['child_list'];
      return childList.map((e) => CardModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load cards: ${response.statusCode}');
    }
  }
}
