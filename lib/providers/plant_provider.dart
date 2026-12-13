import 'package:flutter/material.dart';


class PlantModel {
  final String name;
  final String image;
  final String scientificName;
  final String humidity;
  final String temperature;
  final String light;
  final String watering;
  final String description;
  final String careTip;
  final double price;
  int quantity;

  PlantModel({
    required this.name,
    required this.image,
    required this.scientificName,
    required this.humidity,
    required this.temperature,
    required this.light,
    required this.watering,
    required this.description,
    required this.careTip,
    required this.price,
    this.quantity=1,
  });
}

class PlantProvider extends ChangeNotifier {
  final List<PlantModel> _plants = [

    PlantModel(
      name: 'بوتس',
      image: 'assets/6.png',
      scientificName: 'Epipremnum aureum',
      humidity: 'متوسطة',
      temperature: '15-30°C',
      light: 'إضاءة ساطعة غير مباشرة',
      watering: 'عند جفاف السطح العلوي للتربة',
      description: 'نبات متسلق داخلي سهل العناية، ينمو بسرعة ويصفي الهواء بكفاءة.',
      careTip: 'يمكن وضعه في الماء أو التربة، وهو مثالي للمبتدئين.',
      price: 50.0,
    ),

    PlantModel(
      name: 'سانسيفيريا',
      image: 'assets/7.png',
      scientificName: 'Sansevieria trifasciata',
      humidity: 'منخفضة',
      temperature: '15-35°C',
      light: 'تحمل الإضاءة المنخفضة إلى الساطعة',
      watering: 'قليلاً، كل أسبوعين إلى ثلاثة',
      description: 'نبات صبوري جداً يُعرف بجلد النمر، وينقي الهواء حتى في الليل.',
      careTip: 'أكبر خطر يواجهه هو زيادة الري، لذا اترك التربة تجف تماماً.',
      price: 60.0,
    ),

    PlantModel(
      name: 'زي زي',
      image: 'assets/8.png',
      scientificName: 'Zamioculcas zamiifolia',
      humidity: 'رطوبه عاليه',
      temperature: '18-28°C',
      light: 'ضوء غير مباشر',
      watering: 'ري بعد 3-2 أيام',
      description: 'من النباتات الداخليه الجميله والمقاومه يتميز بأوراقه اللامعه والساطعه القويه.',
      careTip: 'تجنب الافراط في الري\nامسح الاوراق من الغبار\nيفضل استخدام تربه جيده التصريف',
      price: 65.0,
    ),

    PlantModel(
      name: 'زنبق السلام',
      image: 'assets/9.png',
      scientificName: 'Spathiphyllum',
      humidity: 'عالية',
      temperature: '18-27°C',
      light: 'ظل أو إضاءة خفيفة غير مباشرة',
      watering: 'بانتظام للحفاظ على رطوبة التربة',
      description: 'يتميز بأزهاره البيضاء الناصعة وأوراقه الخضراء الداكنة.',
      careTip: 'يدلّك على تعطشه بحدوث ذبول مؤقت يعود لطبيعته فور ريه.',
      price: 80.0,
    ),

    PlantModel(
      name: 'كالاتيا',
      image: 'assets/10.png',
      scientificName: 'Calathea',
      humidity: 'عالية جداً',
      temperature: '18-24°C',
      light: 'إضاءة غير مباشرة خافتة',
      watering: 'الحفاظ على رطوبة التربة دون إغراق',
      description: 'يُعرف بنبات المصلي، تترایح أوراقه ليلاً ونهاراً بنقوش خلابة.',
      careTip: 'يفضل ريّه بماء عذب وخالٍ من الكلور.',
      price: 70.0,
    ),

    PlantModel(
      name: 'مونستيرا',
      image: 'assets/11.png',
      scientificName: 'Monstera Deliciosa',
      humidity: 'رطوبه متوسطه',
      temperature: '18-28°C',
      light: 'غير مباشر',
      watering: 'مرة أسبوعياً',
      description: 'نبات استوائي دائم الخضره يتميز بأوراقه الكبيره ذات الفتحات الطبيعيه ويعد من أكثر النباتات الداخليه جمالا وشهره.',
      careTip: 'قم بمسح الأوراق بقطعة قماش مبللة بين الحين والآخر\nتجنبي تعريضها لاشعه الشمس المباشره\nيمكن تسميده مره كل شهر في الربيع والصيف.',
      price: 75.0,
    ),
  ];

  final List<PlantModel> _cart = [];

  List<PlantModel> get plants => _plants;
  List<PlantModel> get cart => _cart;

  void addToCart(PlantModel plant) {
    if (!_cart.contains(plant)) {
      plant.quantity = 1;
      _cart.add(plant);
    }
    else{
      plant.quantity++;
    }
    notifyListeners();
  }

  void removeFromCart(PlantModel plant) {
    _cart.remove(plant);
    notifyListeners();
  }

  void incrementQuantity(PlantModel plant){
    plant.quantity++;
    notifyListeners();
  }

  void decrementQuantity(PlantModel plant){
    if(plant.quantity >1){
      plant.quantity--;
    }
    else{
      _cart.remove(plant);
    }
    notifyListeners();
  }

  void clearCart(){
    _cart.clear();
    notifyListeners();
  }

  double get totalPrice{
    double total =0;
    for(var item in _cart){
      total +=item.price * item.quantity;
    }
    return total;
  }

  int get totalItemsCount{
    int count =0;
    for(var item in _cart){
      count += item.quantity;
    }
    return count;
  }
}