import 'package:flutter/material.dart';

import '../models/alat_model.dart';
import '../services/alat_service.dart';

class AlatController extends ChangeNotifier {

  final AlatService service =
      AlatService();

  List<AlatModel> daftarAlat = [];

  bool loading = false;

  Future<void> getAlat() async {

    loading = true;

    notifyListeners();

    try {

      daftarAlat =
          await service.getAlat();

    } catch (e) {

      print(e);

    }

    loading = false;

    notifyListeners();
  }

}