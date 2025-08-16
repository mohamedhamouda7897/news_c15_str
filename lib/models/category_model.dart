class CategoryModel {
  String image;
  String id;
  String name;

  CategoryModel({required this.id, required this.name, required this.image});

  static List<CategoryModel> getCategories() {
    return [
      CategoryModel(id: "sports", name: "Sports", image: "sport"),
      CategoryModel(id: "business", name: "Business", image: "business"),
      CategoryModel(id: "general", name: "General", image: "general"),
      CategoryModel(id: "technology", name: "Technology", image: "technology"),
      CategoryModel(id: "science", name: "Science", image: "science"),
      CategoryModel(id: "health", name: "Health", image: "health"),
      CategoryModel(id: "entertainment", name: "Entertainment", image: "entertainment"),
    ];
  }
}
