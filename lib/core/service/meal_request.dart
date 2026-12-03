import 'package:flutter_learning_lab/core/model/meal_model.dart';
import 'package:flutter_learning_lab/core/service/http_request.dart';

class MealRequest {
  Future<List<MealModel>> getMealList() async {
    final res = await HttpRequest.send("/getCategoryList");
    final dataListStr = res["meal"];
    List<MealModel> mealList = [];
    for (var data in dataListStr) {
      mealList.add(MealModel.fromJson(data));
    }
    return mealList;
  }
}