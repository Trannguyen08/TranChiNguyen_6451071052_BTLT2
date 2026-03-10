import '../models/food_item.dart';

class AppConstants {
  static const String appBarTitle = 'DANH SÁCH MÓN ĂN';

  static const List<FoodItem> foodList = [
    FoodItem(
      name: 'Phở Bò',
      description: 'Phở Bò Đặc Biệt',
      price: '65,000 VND',
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a4/Pho_bo.jpg/320px-Pho_bo.jpg',
    ),
    FoodItem(
      name: 'Bún Chả',
      description: 'Bún Chả Hà Nội',
      price: '55,000 VND',
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0b/Bun_cha.jpg/320px-Bun_cha.jpg',
    ),
    FoodItem(
      name: 'Cơm Tấm',
      description: 'Cơm Tấm Sườn Bì Chả',
      price: '50,000 VND',
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/5/cinquante/Com_tam.jpg/320px-Com_tam.jpg',
    ),
    FoodItem(
      name: 'Bánh Mì',
      description: 'Bánh Mì Thịt Nướng',
      price: '35,000 VND',
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e9/Banh_mi.jpg/320px-Banh_mi.jpg',
    ),
    FoodItem(
      name: 'Gỏi Cuốn',
      description: 'Gỏi Cuốn Tôm Thịt',
      price: '40,000 VND',
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d1/GoiCuon.jpg/320px-GoiCuon.jpg',
    ),
  ];
}

