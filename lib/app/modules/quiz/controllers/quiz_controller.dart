
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class QuizController extends GetxController {
  //TODO: Implement QuizController

  final Dio dio = Dio();
  RxList result = [].obs;

  RxInt currentQuestionIndex = 0.obs;
  RxString selected  = ''.obs;

  @override
  void onInit() {
    // apiCall();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }


  Future<void> apiCall()async {
    final response  = await dio.get('https://opentdb.com/api.php?amount=10&difficulty=easy&type=multiple');
    result.value = response.data['results'];

    print(result);
    print(result.length);
  }

}
