
import 'dart:async';
import 'package:flutter/material.dart';

import '../data/model/banner_model.dart';
import '../data/model/category_model.dart';
import '../data/model/product_model.dart';
import '../data/repositories/home_repository.dart';

class HomeProvider extends ChangeNotifier {
  final HomeRepository repository;

  HomeProvider(this.repository) {
    _listenToHomeData();
  }


  // FIREBASE DATA


  List<ProductModel> products = [];
  List<CategoryModel> categories = [];
  List<BannerModel> banners = [];


  // LOADING


  bool isProductLoading = true;
  bool isCategoryLoading = true;
  bool isBannerLoading = true;


  // ERRORS


  String? productError;
  String? categoryError;
  String? bannerError;


  // FIREBASE SUBSCRIPTIONS


  StreamSubscription<List<ProductModel>>? _productSubscription;
  StreamSubscription<List<CategoryModel>>? _categorySubscription;
  StreamSubscription<List<BannerModel>>? _bannerSubscription;


  // FILTER STATE


  RangeValues selectedPriceRange =
  const RangeValues(0, 200);

  Set<String> selectedColors = {};
  Set<String> selectedSizes = {};

  String selectedFilterCategory = 'All';


  // NORMALIZE VALUES


  String _normalize(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]'), '');
  }


  // START FIREBASE LISTENERS


  void _listenToHomeData() {
    getProducts();
    getCategories();
    getBanners();
  }


  // GET PRODUCTS


  void getProducts() {
    _productSubscription?.cancel();

    _productSubscription = repository.getProducts().listen(
          (data) {
        products = data;
        isProductLoading = false;
        productError = null;

        notifyListeners();
      },
      onError: (error) {
        productError = error.toString();
        isProductLoading = false;

        notifyListeners();
      },
    );
  }


  // GET CATEGORIES


  void getCategories() {
    _categorySubscription?.cancel();

    _categorySubscription = repository.getCategories().listen(
          (data) {
        categories = data;
        isCategoryLoading = false;
        categoryError = null;

        notifyListeners();
      },
      onError: (error) {
        categoryError = error.toString();
        isCategoryLoading = false;

        notifyListeners();
      },
    );
  }


  // GET BANNERS


  void getBanners() {
    _bannerSubscription?.cancel();

    _bannerSubscription = repository.getBanners().listen(
          (data) {
        banners = data;
        isBannerLoading = false;
        bannerError = null;

        notifyListeners();
      },
      onError: (error) {
        bannerError = error.toString();
        isBannerLoading = false;

        notifyListeners();
      },
    );
  }


  // SALE PRODUCTS


  List<ProductModel> get saleProducts {
    return products.where((product) {
      return product.isOnSale;
    }).toList();
  }


  // FEATURED PRODUCTS


  List<ProductModel> get featuredProducts {
    return products.where((product) {
      return product.isFeatured;
    }).toList();
  }


  // FILTER BY CATEGORY
  // Men's / Women's / Kids


  List<ProductModel> getProductsByCategory(String category) {
    final selected = _normalize(category);

    if (selected == 'all') {
      return products;
    }

    return products.where((product) {
      return _normalize(product.category) == selected;
    }).toList();
  }


  // FILTER BY SUBCATEGORY
  // Shoes / Clothes / Accessories


  List<ProductModel> getProductsBySubCategory(
      String subCategory) {
    final selected = _normalize(subCategory);

    if (selected == 'all') {
      return products;
    }

    return products.where((product) {
      return _normalize(product.subCategory) == selected;
    }).toList();
  }


  // FILTER BY SEASON
  // Summer / Winter / All Season


  List<ProductModel> getProductsBySeason(String season) {
    final selected = _normalize(season);

    if (selected == 'all') {
      return products;
    }

    return products.where((product) {
      return _normalize(product.season) == selected;
    }).toList();
  }


  // UPDATE PRICE RANGE


  void updatePriceRange(RangeValues values) {
    selectedPriceRange = values;
    notifyListeners();
  }


  // TOGGLE COLOR


  void toggleFilterColor(String color) {
    if (selectedColors.contains(color)) {
      selectedColors.remove(color);
    } else {
      selectedColors.add(color);
    }

    notifyListeners();
  }


  // TOGGLE SIZE


  void toggleFilterSize(String size) {
    if (selectedSizes.contains(size)) {
      selectedSizes.remove(size);
    } else {
      selectedSizes.add(size);
    }

    notifyListeners();
  }


  // UPDATE FILTER CATEGORY


  void updateFilterCategory(String category) {
    selectedFilterCategory = category;
    notifyListeners();
  }


  // MATCH CATEGORY


  bool _matchesCategory(ProductModel product) {
    final selected = _normalize(selectedFilterCategory);
    final category = _normalize(product.category);
    final season = _normalize(product.season);

    // ALL
    if (selected == 'all') {
      return true;
    }

    // SUMMER / WINTER
    if (selected == 'summer' || selected == 'winter') {
      return season == selected;
    }

    // MEN
    if (selected == 'men' || selected == 'mens') {
      return category == 'men' || category == 'mens';
    }

    // WOMEN
    if (selected == 'woman' ||
        selected == 'women' ||
        selected == 'womens') {
      return category == 'woman' ||
          category == 'women' ||
          category == 'womens';
    }

    // KIDS BOY
    if (selected == 'kidsboy') {
      return category == 'kidsboy';
    }

    // KIDS GIRL
    if (selected == 'kidsgirl') {
      return category == 'kidsgirl';
    }

    // GENERAL KIDS
    if (selected == 'kids' || selected == 'kid') {
      return category == 'kids' ||
          category == 'kid' ||
          category == 'kidsboy' ||
          category == 'kidsgirl';
    }

    return category == selected;
  }


  // REAL-TIME FILTERED PRODUCTS


  List<ProductModel> get filteredProducts {
    return products.where((product) {

      // PRICE
      final matchesPrice =
          product.price >= selectedPriceRange.start &&
              product.price <= selectedPriceRange.end;

      // COLOR
      final matchesColor =
          selectedColors.isEmpty ||
              product.colors.any((color) {
                return selectedColors.any((selected) {
                  return _normalize(color) == _normalize(selected);
                });
              });

      // SIZE
      final matchesSize =
          selectedSizes.isEmpty ||
              product.sizes.any((size) {
                return selectedSizes.any((selected) {
                  return _normalize(size) == _normalize(selected);
                });
              });

      // CATEGORY / SEASON
      final matchesCategory = _matchesCategory(product);

      return matchesPrice &&
          matchesColor &&
          matchesSize &&
          matchesCategory;

    }).toList();
  }


  // RESET ALL FILTERS


  void resetFilters() {
    selectedPriceRange = const RangeValues(0, 200);

    selectedColors.clear();
    selectedSizes.clear();

    selectedFilterCategory = 'All';

    notifyListeners();
  }


  // DISPOSE FIREBASE LISTENERS


  @override
  void dispose() {
    _productSubscription?.cancel();
    _categorySubscription?.cancel();
    _bannerSubscription?.cancel();

    super.dispose();
  }
}
