import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/generation_model.dart';

class HistoryController extends GetxController {
  final _box = GetStorage();
  var history = <GenerationModel>[].obs;

  @override
  void onInit() {
    loadHistory();
    super.onInit();
  }

  void loadHistory() {
    List? storedHistory = _box.read<List>('history');
    if (storedHistory != null) {
      history.value = storedHistory
          .map((e) => GenerationModel.fromJson(e))
          .toList();
    }
  }

  void addToHistory(GenerationModel item) {
    history.insert(0, item); // Add to top
    _box.write('history', history.map((e) => e.toJson()).toList());
  }

  void deleteFromHistory(String id) {
    history.removeWhere((element) => element.id == id);
    _box.write('history', history.map((e) => e.toJson()).toList());
  }
}
