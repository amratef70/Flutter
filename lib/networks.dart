import 'package:flutter/material.dart';
import 'package:wifi_scan/wifi_scan.dart';
import 'details.dart';


class NetworksPage extends StatefulWidget {
  const NetworksPage({super.key});

  @override

  /// اعادة تعريف لدالة موجودة في فئة الاب createState
  State<NetworksPage> createState() => _NetworksPageState();
}

class _NetworksPageState extends State<NetworksPage> {
  /// هنا انشاء مصفوفة للشبكات تلقائي حسب مايظهرين من <WiFiAccessPoint>
  ///
  List<WiFiAccessPoint> networks = [];

  /// جاري التحميل
  bool _isLoading = false;
  /// متغير نستخدمه اذا كان يوجد اي مشكله
  String _scanError = "";

  @override
  void initState() {
    super.initState();
    _scanNetworks();
  }


}