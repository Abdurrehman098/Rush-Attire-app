import '../model/banner_model.dart';
import '../model/category_model.dart';
import '../model/product_model.dart';
import '../services/firebase_services.dart';

class HomeRepository {
  final FirebaseService service;

  HomeRepository(this.service);

  // Products
  Stream<List<ProductModel>> getProducts() {
    return service.getProducts().map((snapshot) {
      return snapshot.docs.map((doc) {
        return ProductModel.fromMap(
          doc.id,
          doc.data(),
        );
      }).toList();
    });
  }

  // Categories
  Stream<List<CategoryModel>> getCategories() {
    return service.getCategories().map((snapshot) {
      return snapshot.docs.map((doc) {
        return CategoryModel.fromMap(
          doc.id,
          doc.data(),
        );
      }).toList();
    });
  }

  // Banners
  Stream<List<BannerModel>> getBanners() {
    return service.getBanners().map((snapshot) {
      return snapshot.docs.map((doc) {
        return BannerModel.fromMap(
          doc.id,
          doc.data(),
        );
      }).toList();
    });
  }
}