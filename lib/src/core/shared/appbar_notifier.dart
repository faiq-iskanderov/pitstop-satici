import 'package:flutter/material.dart';
import 'package:Pitstop_Partner/src/features/brand/domain/entities/brand_entity.dart' as brand_entity;
import 'package:Pitstop_Partner/src/features/carmodels/domain/entities/car_models_entity.dart' as car_models_entity;
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_bloc.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_state.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class AppbarNotifier extends ChangeNotifier {
  final TextEditingController controller = TextEditingController();
  final TextEditingController modelsController = TextEditingController();
  final TextEditingController yearcontroller = TextEditingController();
  final DraggableScrollableController draggableController = DraggableScrollableController();
  final DraggableScrollableController modeldraggableController = DraggableScrollableController();
  final DraggableScrollableController yearDraggableController = DraggableScrollableController();
  final FocusNode yearFocusNode = FocusNode();
  final FocusNode modelsFocusNode = FocusNode();
  final FocusNode focusNode = FocusNode();
  bool isOpen = false;
  List<brand_entity.DatumEntity> filteredData = [];
  List<brand_entity.DatumEntity> allBrandsData = [];
  List<car_models_entity.DatumEntity> allModelsData = [];
  List<car_models_entity.DatumEntity> filteredModelData = [];
  double initialChildSize = 0.5;
  String currentPage = "";
  

  void setCurrentPage(String pagename) {
    currentPage = pagename;
    notifyListeners();
  }

  void setOpened(bool value) {
    isOpen = value;
    notifyListeners();
  }

  void setBrands(List<brand_entity.DatumEntity> brands) {
    allBrandsData = List.from(brands);
    filteredData = List.from(brands);
    controller.removeListener(filterBrands);
    controller.addListener(filterBrands);
    notifyListeners();
  }

  void setModels(List<car_models_entity.DatumEntity> models) {
    allModelsData = List.from(models);
    filteredModelData = List.from(models);
    modelsController.removeListener(filterModels);
    modelsController.addListener(filterModels);
    notifyListeners();
  }

  void filterModels() {
    final String query = modelsController.text.toLowerCase();
    if (query.isEmpty) {
      filteredModelData = List.from(allModelsData);
    }
      filteredModelData = allModelsData
          .where((brand) => brand.name!.toLowerCase().contains(query))
          .toList();
      notifyListeners();
  }

  void filterBrands() {
    final String query = controller.text.toLowerCase();
    final BrandState state = getIt<BrandBloc>().state;
    if (state is BrandSuccess) {
      filteredData = allBrandsData
          .where((brand) => brand.name!.toLowerCase().contains(query))
          .toList();
      notifyListeners();
    }
  }

  @override
  void dispose() {
    draggableController.dispose();
    modeldraggableController.dispose();
    yearDraggableController.dispose();
    controller.removeListener(filterBrands);
    modelsController.removeListener(filterModels);
    controller.dispose();
    modelsController.dispose();
    yearcontroller.dispose();
    modelsFocusNode.dispose();
    yearFocusNode.dispose();
    focusNode.dispose();
    super.dispose();
  }
}
