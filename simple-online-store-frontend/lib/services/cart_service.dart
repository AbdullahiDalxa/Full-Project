import 'package:flutter/material.dart';

class CartService extends ChangeNotifier {
  // Waxaan ka saarnay 'static' si aan u isticmaalno Provider
  final List<Map<String, dynamic>> _items = [];

  // Getter si looga aqriyo xogta dibadda
  List<Map<String, dynamic>> get items => _items;

  // Function-ka alaabta lagu darayo
  void add(Map<String, dynamic> product) {
    final index = _items.indexWhere((p) => p['_id'] == product['_id']);

    if (index >= 0) {
      _items[index]['qty'] += 1;
    } else {
      _items.add({
        ...product,
        'qty': 1,
      });
    }
    // Tan ayaa muhiim ah: waxay u sheegaysaa UI-ga inay is-cusboonaysiiyaan
    notifyListeners(); 
  }

  // Function-ka qadarka (quantity) lagu dhimayo
  void decrease(Map<String, dynamic> product) {
    final index = _items.indexWhere((p) => p['_id'] == product['_id']);

    if (index >= 0) {
      if (_items[index]['qty'] > 1) {
        _items[index]['qty'] -= 1;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  // In alaabta oo dhan laga saaro Cart-ka
  void remove(Map<String, dynamic> product) {
    _items.removeWhere((p) => p['_id'] == product['_id']);
    notifyListeners();
  }

  // In la faaruqiyo Cart-ka (tusaale ahaan iibsashada ka dib)
  void clear() {
    _items.clear();
    notifyListeners();
  }

  // Isu-geynta qiimaha alaabta ku jirta Cart-ka
  double total() {
    double sum = 0;
    for (var p in _items) {
      // Hubi in price iyo qty ay yihiin tiro (double/int)
      sum += (p['price'] * p['qty']);
    }
    return sum;
  }

  // Tirada alaabta ku jirta Cart-ka (Product count)
  int get count => _items.length;
}