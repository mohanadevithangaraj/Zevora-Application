import 'package:bloc/bloc.dart';
import 'package:fresh_track/blocs/category/category_event.dart';
import 'package:fresh_track/models/categories_models.dart';
import 'package:fresh_track/services/category_Services.dart';

part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryDataBase categoryDataBase = CategoryDataBase();

  CategoryBloc() : super(CategoryInitial()) {
    on<GetCategoryEvent>(_getCategoryBloc);
    on<AddCategoryEvent>(_addCategoryBloc);
    on<UpdateCategoryEvent>(_updateCategoryBloc);
    on<DeleteCategoryEvent>(_deleteCategoryBloc);
  }
}

//GET THE CATEGORY BLOC
Future<void> _getCategoryBloc(GetCategoryEvent event, Emitter<CategoryState> emit) async{
  emit(CategoryLoading());
  try{
    final  categories = await CategoryDataBase().getCategories();
    emit(CategoryLoaded(categories: categories));
    }
  catch(error){
    print('Error: $error');
    emit(CategoryError(error: error.toString()));
  }
}



  //ADD THE CATEGORY BLOC
Future<void> _addCategoryBloc(AddCategoryEvent event, Emitter<CategoryState> emit) async{
try{
  final bool isAdded = await CategoryDataBase().CategoryInsertData(event.category);
  print('Category Added: $isAdded');
  if(isAdded){
    add(GetCategoryEvent());
  }
  else{
    emit(CategoryError(error: 'Failed to add category'));
  }
}catch(error){
  print('Error: $error');
  emit(CategoryError(error: error.toString()));
}
}





//UPDATE THE CATEGORY BLOC
Future<void> _updateCategoryBloc(UpdateCategoryEvent event, Emitter<CategoryState> emit) async{
  emit(CategoryLoading());
  try{
    final bool isUpdated = await CategoryDataBase().CategoryUpdateData(event.category);
    print('Category Updated: $isUpdated');
    if(isUpdated){
      add(GetCategoryEvent());
    }
    else{
      emit(CategoryError(error: 'Failed to update category'));
    }
  }catch(error){
    print('Error: $error');
    emit(CategoryError(error: error.toString()));
  }

}





//DELETE THE CATEGORY BLOC
Future<void> _deleteCategoryBloc(DeleteCategoryEvent event, Emitter<CategoryState> emit) async{
  emit(CategoryLoading());
  try{
    final bool isDeleted = await CategoryDataBase().CategoryDeleteData(event.categoryId as CategoriesModels);

    print('Category Deleted: $isDeleted');
    if(isDeleted){
      add(GetCategoryEvent());
    }
    else{
      emit(CategoryError(error: 'Failed to delete category'));
    }
    }catch(error){
    print('Error: $error');
    emit(CategoryError(error: error.toString()));
  }
}

void add(GetCategoryEvent getCategoryEvent) {}
