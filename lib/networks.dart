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

  ///  دالة تستخدم لمسح شبكات ا _scanNetworks()
  Future<void> _scanNetworks() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _scanError = "";
      networks = [];
    });

    try {
      ///
      final result = await WiFiScan.instance.getScannedResults();
      if (!mounted) return;
      setState(() {
        /// متغير يستخدم لتخزين الشبكات التي تم الحصوا عليها result
        networks = result;
        _isLoading = false;
      });
      /// شرط
      if (networks.isEmpty && _scanError.isEmpty) { // عرض الرسالة فقط إذا لم يكن هناك خطأ آخر
        _scanError = "لم يتم العثور على شبكات. تأكد أن Wi-Fi والموقع مفعلان.";
        setState(() {}); // لتحديث الواجهة بالرسالة
      }

    } catch (e) {
      if (!mounted) return;
      setState(() {
        // رسالة خطأ عامة في حالة فشل الفحص لأي سبب (بما في ذلك الأذونات)
        _scanError = "لم يتم العثور على شبكات. تأكد أن Wi-Fi والموقع مفعلان، وأن الأذونات ممنوحة.";
        _isLoading = false;
      });
    }
  }

  IconData getSignalIcon(int level) {
    if (level > -55) {
      return Icons.signal_wifi_4_bar;
    } else if (level > -75) {
      return Icons.wifi;
    } else {
      return Icons.signal_wifi_0_bar;
    }
  }

  bool _isNetworkSecured(String capabilities) {
    final securedIdentifiers = ['WEP', 'PSK', 'WPA', 'SAE', 'EAP'];
    return securedIdentifiers.any((id) => capabilities.toUpperCase().contains(id));
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(


      appBar: AppBar(
        title: const Text("الشبكات القريبة"),
        backgroundColor: Colors.cyan,

      ),


      floatingActionButton: FloatingActionButton(
        onPressed: _scanNetworks,
        backgroundColor: Colors.cyan,
        child: const Icon(Icons.refresh),
      ),

    );
  }

    }