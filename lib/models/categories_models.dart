
class CategoriesModels {
  final int categoryId;
  final String categoryName;
  final String categoryImage;
  final String categoryDescription;

  CategoriesModels({
    required this.categoryId,
    required this.categoryName,
    required this.categoryImage,
    required this.categoryDescription,
  });

  factory CategoriesModels.fromJson(Map<String, dynamic> json) {
    return CategoriesModels(
      categoryId: (json['categoryId'] as num).toInt(),
      categoryName: json['categoryName'] ?? '',
      categoryImage: json['categoryImage'] ?? '',
      categoryDescription: json['categoryDescription'] ?? '',
    );
  }

  Map<String, dynamic> CategorytoJsonUpdate() {
    return {
      'categoryId': categoryId,
      'categoryName': categoryName,
      'categoryImage': categoryImage,
      'categoryDescription': categoryDescription,
    };
  }

  Map<String, dynamic> CategorytoJsonAdd() {
    return {
      'categoryName': categoryName,
      'categoryImage': categoryImage,
      'categoryDescription': categoryDescription,
    };
  }
}
