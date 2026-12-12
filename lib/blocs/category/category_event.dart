
import 'package:fresh_track/models/categories_models.dart';

abstract class CategoryEvent {}
class GetCategoryEvent extends CategoryEvent {}


class AddCategoryEvent extends CategoryEvent {
  final CategoriesModels category;

  AddCategoryEvent({
    required this.category});
}



class UpdateCategoryEvent extends CategoryEvent {
  final CategoriesModels category;
  UpdateCategoryEvent({
    required this.category});
}



class DeleteCategoryEvent extends CategoryEvent {
  final CategoriesModels categoryId;
  DeleteCategoryEvent({
    required this.categoryId});
}
