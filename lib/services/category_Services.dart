
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fresh_track/models/categories_models.dart';

class CategoryDataBase {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  // ADD CATEGORY
  Future<bool> CategoryInsertData(
      CategoriesModels categoriesss) async {
    try {
      await firestore.collection('categories').add(
        categoriesss.CategorytoJsonAdd(),);
      print('Category Added Successfully');
      return true;
    } catch (error) {
      print('Category Insert Error: $error');
      return false;
    }
  }

  // GET CATEGORY
  Future<List<CategoriesModels>> getCategories() async {
      try {
        final snapshot = await firestore.collection('categories').get();
        return snapshot.docs
            .map((doc) => CategoriesModels.fromJson(doc.data()))
            .toList();
      } catch (e) {
        print('Category Get Error: $e');
        return [];
      }
    }


  // UPDATE CATEGORY
  Future<bool> CategoryUpdateData(
      CategoriesModels categoriesss) async {
    try {
      final snapshot = await firestore
          .collection('categories')
          .where(
        'categoryId',
        isEqualTo: categoriesss.categoryId,
      )
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        print('Category not found');
        return false;
      }

      await snapshot.docs.first.reference.update(
        categoriesss.CategorytoJsonUpdate(),
      );

      print('Category Updated Successfully');
      return true;
    } catch (error) {
      print('Category Update Error: $error');
      return false;
    }
  }

  // DELETE CATEGORY
  Future<bool> CategoryDeleteData(
      CategoriesModels categoriesss) async {
    try {
      final snapshot = await firestore
          .collection('categories')
          .where(
        'categoryId',
        isEqualTo: categoriesss.categoryId,
      )
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        print('Category not found');
        return false;
      }

      await snapshot.docs.first.reference.delete();

      print('Category Deleted Successfully');
      return true;
    } catch (error) {
      print('Category Delete Error: $error');
      return false;
    }
  }
}
