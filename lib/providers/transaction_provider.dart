import 'package:flutter/foundation.dart';

import '../models/pelanggan.dart';
import '../models/item_laundry.dart';

class TransactionProvider extends ChangeNotifier {
  Pelanggan? _pelanggan;

  final List<ItemLaundry> _items = [];

  String _catatan = '';

  DateTime? _estimasiSelesai;

  Pelanggan? get pelanggan => _pelanggan;

  List<ItemLaundry> get items => List.unmodifiable(_items);

  String get catatan => _catatan;

  DateTime? get estimasiSelesai => _estimasiSelesai;

  int get jumlahItem => _items.length;

  bool get isEmpty => _items.isEmpty;

  int get subtotal {
    return _items.fold<int>( 0, (total, item) => total + item.subtotal,);
  }

  void pilihPelanggan(Pelanggan pelanggan) {    
    _pelanggan = pelanggan;    notifyListeners(); 
  }

  void tambahItem(ItemLaundry item) {    
    _items.add(item);    notifyListeners();  
  }

  void ubahItem(ItemLaundry itemBaru) {
    final index = _items.indexWhere(
      (item) => item.id == itemBaru.id,
    );

    if (index == -1) return;

    _items[index] = itemBaru;

    notifyListeners();
  }

  void hapusItem(String id) {
    _items.removeWhere(
      (item) => item.id == id,
    );
    notifyListeners();
  }
  void ubahCatatan(String value) {
    _catatan = value;
    notifyListeners(); 
  }

  void ubahEstimasi(DateTime value) {
    _estimasiSelesai = value;
    notifyListeners();
  }

  void reset() {
    _pelanggan = null;
    _items.clear();
    _catatan = '';
    _estimasiSelesai = null;

    notifyListeners();
  }
}