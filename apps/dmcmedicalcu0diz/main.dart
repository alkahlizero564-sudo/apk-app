// DESIGN: DMC للمعدات الطبية والمستهلكات الطبية | طبية احترافية نظيفة | 212
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io' as dsio;
import 'dart:convert' as dsjs;

import 'dart:async' as apkas;
import 'dart:convert' as apkjs;
import 'dart:io' as apkio;
import 'package:flutter/widgets.dart' as apkw;
import 'package:url_launcher/url_launcher.dart' as apkul;

void main() {
  runApp(
    DsApp(
      hue: 212,
      title: 'DMC للمعدات الطبية',
      home: SplashScreen(),
    ),
  );
}

class SupaApi {
  static const String baseUrl = 'https://jvjtgzewumfecjdpekna.supabase.co/rest/v1';
  static const String anonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imp2anRnemV3dW1mZWNqZHBla25hIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTE2NDYzMzcsImV4cCI6MjEwNzIyMjMzN30.1gck73ek8ErBtcF7xAtFM1TdvNim_1NzFVNej_mptBE';

  static Future<dynamic> openUrl(
    String tableOrPath, {
    String method = 'GET',
    Map<String, dynamic>? body,
    bool preferReturn = false,
  }) async {
    final client = HttpClient();
    client.connectionTimeout = Duration(seconds: 12);
    try {
      final uri = Uri.parse('$baseUrl/$tableOrPath');
      HttpClientRequest req;
      if (method == 'POST') {
        req = await client.postUrl(uri);
      } else if (method == 'PATCH') {
        req = await client.patchUrl(uri);
      } else if (method == 'DELETE') {
        req = await client.deleteUrl(uri);
      } else {
        req = await client.getUrl(uri);
      }
      req.headers.set('apikey', anonKey);
      req.headers.set('Authorization', 'Bearer $anonKey');
      req.headers.set('Content-Type', 'application/json');
      if (preferReturn) {
        req.headers.set('Prefer', 'return=representation');
      }
      if (body != null) {
        req.add(utf8.encode(jsonEncode(body)));
      }
      final res = await req.close().timeout(Duration(seconds: 12));
      final text = await res.transform(utf8.decoder).join();
      if (res.statusCode >= 200 && res.statusCode < 300) {
        if (text.trim().isEmpty) return null;
        return jsonDecode(text);
      }
      throw Exception('HTTP ${res.statusCode}: $text');
    } finally {
      client.close(force: true);
    }
  }
}

class DmcMark extends StatelessWidget {
  final double size;
  final double fontSize;
  final double radius;

  const DmcMark({
    super.key,
    this.size = 44,
    this.fontSize = 15,
    this.radius = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0EA5E9), Color(0xFF10B981)],
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF0EA5E9).withValues(alpha: 0.28),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        'DMC',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w900,
          fontSize: fontSize,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void _goNext() {
    final savedEmail = DS.get('dmc_user_email', '');
    final target = (savedEmail is String && savedEmail.isNotEmpty)
        ? MainCustomerShell()
        : AuthScreen();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: Duration(milliseconds: 350),
        pageBuilder: (_, __, ___) => target,
        transitionsBuilder: (_, anim, __, child) {
          return FadeTransition(opacity: anim, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DsBadge(text: 'تطبيق الزبائن الرسمي', kind: 'ok'),
                    Text(
                      'الإصدار 1.0',
                      style: TextStyle(color: Colors.black54, fontSize: 12),
                    ),
                  ],
                ),
                Column(
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.85, end: 1.0),
                      duration: Duration(milliseconds: 550),
                      curve: Curves.easeOutBack,
                      builder: (_, val, child) =>
                          Transform.scale(scale: val, child: child),
                      child: DmcMark(size: 82, fontSize: 26, radius: 24),
                    ),
                    SizedBox(height: 18),
                    Text(
                      'DMC للمعدات الطبية',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1E62B5),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'DIALA MEDICAL & CHEMICAL EQUIPMENT',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.black54,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'تجهيزات طبية ومستهلكات معامل معتمدة بأسعار محدثة لحظياً وتوصيل سريع لمدن ولاية نهر النيل.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    DsCard(
                      child: Column(
                        children: [
                          DsItem(
                            emoji: '📍',
                            title: 'العنوان',
                            subtitle: 'بربر - شمال مستشفى بربر',
                          ),
                          Divider(height: 1),
                          DsItem(
                            emoji: '📞',
                            title: 'أرقام التواصل',
                            subtitle: '0119577230 - 01174381860',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 14),
                    DsButton(
                      label: 'ابدأ التسوق الآن',
                      icon: Icons.arrow_back_rounded,
                      block: true,
                      onPressed: _goNext,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();
  bool _isRegister = false;
  bool _loading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitAuth() async {
    final email = _emailCtrl.text.trim().toLowerCase();
    final pass = _passCtrl.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      dsToast(context, 'يرجى إدخال بريد إلكتروني صحيح');
      return;
    }
    if (pass.length < 4) {
      dsToast(context, 'كلمة المرور يجب أن لا تقل عن 4 أحرف');
      return;
    }

    setState(() => _loading = true);
    try {
      final encodedEmail = Uri.encodeComponent(email);
      final existing = await SupaApi.openUrl(
        'scozqx_users?email=eq.$encodedEmail&select=id,email,password_hash,role',
      );

      if (_isRegister) {
        if (existing is List && existing.isNotEmpty) {
          if (mounted) dsToast(context, 'هذا البريد مسجل مسبقاً، قم بتسجيل الدخول');
          setState(() => _loading = false);
          return;
        }
        final created = await SupaApi.openUrl(
          'scozqx_users',
          method: 'POST',
          preferReturn: true,
          body: {
            'email': email,
            'password_hash': pass,
            'role': 'customer',
          },
        );
        if (created is List && created.isNotEmpty) {
          final user = created.first;
          DS.set('dmc_user_id', user['id'].toString());
          DS.set('dmc_user_email', email);
          if (!mounted) return;
          dsToast(context, 'تم إنشاء حسابك بنجاح');
          _enterApp();
        }
      } else {
        if (existing is List && existing.isNotEmpty) {
          final user = existing.first;
          if (user['password_hash'] == pass) {
            DS.set('dmc_user_id', user['id'].toString());
            DS.set('dmc_user_email', email);
            if (!mounted) return;
            dsToast(context, 'مرحباً بك في DMC');
            _enterApp();
          } else {
            if (mounted) dsToast(context, 'كلمة المرور غير صحيحة');
          }
        } else {
          if (mounted) dsToast(context, 'البريد الإلكتروني غير مسجل');
        }
      }
    } catch (_) {
      if (mounted) dsToast(context, 'تعذر الاتصال بالخادم، تحقق من الإنترنت');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _enterApp() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => MainCustomerShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: ListView(
          padding: EdgeInsets.zero,
          children: [
            DsHero(
              title: _isRegister ? 'إنشاء حساب جديد' : 'تسجيل الدخول',
              subtitle: 'ادخل بحسابك لمتابعة طلباتك وإتمام الشراء بسهولة',
              trailing: DsButton(
                label: 'تصفح كزائر',
                kind: 'ghost',
                onPressed: () {
                  DS.set('dmc_user_id', '');
                  DS.set('dmc_user_email', '');
                  _enterApp();
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  DsCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DsChips(
                          items: ['تسجيل الدخول', 'إنشاء حساب'],
                          index: _isRegister ? 1 : 0,
                          onChanged: (i) => setState(() => _isRegister = i == 1),
                        ),
                        SizedBox(height: 16),
                        DsField(
                          controller: _emailCtrl,
                          label: 'البريد الإلكتروني',
                          hint: 'example@mail.com',
                          keyboard: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 12),
                        DsField(
                          controller: _passCtrl,
                          label: 'كلمة المرور',
                          hint: '••••••••',
                          obscure: true,
                        ),
                        SizedBox(height: 18),
                        DsButton(
                          label: _loading
                              ? 'جاري المعالجة...'
                              : (_isRegister ? 'إنشاء الحساب والدخول' : 'دخول إلى الحساب'),
                          icon: Icons.person_rounded,
                          block: true,
                          onPressed: _loading ? null : _submitAuth,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 14),
                  Text(
                    'بتسجيلك فإنك توافق على شروط الخدمة في DMC للمعدات الطبية',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MainCustomerShell extends StatefulWidget {
  const MainCustomerShell({super.key});

  @override
  State<MainCustomerShell> createState() => _MainCustomerShellState();
}

class _MainCustomerShellState extends State<MainCustomerShell> {
  int _tabIndex = 0;
  Timer? _pollTimer;

  bool _loading = true;
  bool _hasError = false;

  double _usdRate = 1.0;
  String _bankAccountNumber = '';
  String _bankAccountName = '';
  Map<String, double> _deliveryFees = {
    'berber': 0,
    'atbara': 0,
    'damar': 0,
    'abuhamad': 0,
    'shendi': 0,
  };

  List<Map<String, dynamic>> _products = [];
  List<Map<String, dynamic>> _orders = [];
  final List<Map<String, dynamic>> _cart = [];

  final TextEditingController _searchCtrl = TextEditingController();
  final TextEditingController _custNameCtrl = TextEditingController();
  final TextEditingController _custPhoneCtrl = TextEditingController();

  String _deliveryType = 'pickup';
  String _selectedCity = 'berber';
  String _paymentMethod = 'cod';
  String _receiptBase64 = '';
  String _receiptName = '';
  bool _submittingOrder = false;
  int _orderFilterIdx = 0;

  final Map<String, String> _cityNames = {
    'berber': 'بربر',
    'atbara': 'عطبرة',
    'damar': 'الدامر',
    'abuhamad': 'أبوحمد',
    'shendi': 'شندي',
  };

  @override
  void initState() {
    super.initState();
    _fetchAllData();
    _pollTimer = Timer.periodic(Duration(seconds: 5), (_) => _fetchAllData(silent: true));
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _searchCtrl.dispose();
    _custNameCtrl.dispose();
    _custPhoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _fetchAllData({bool silent = false}) async {
    if (!silent && mounted) {
      setState(() {
        _loading = true;
        _hasError = false;
      });
    }
    try {
      final settingsRes = await SupaApi.openUrl('scozqx_system_settings?select=*&limit=1');
      final productsRes = await SupaApi.openUrl('scozqx_products?select=*&order=id.desc');

      final uid = DS.get('dmc_user_id', '').toString();
      String ordersQuery = 'scozqx_orders?select=*&order=created_at.desc';
      if (uid.isNotEmpty) {
        ordersQuery = 'scozqx_orders?customer_id=eq.$uid&select=*&order=created_at.desc';
      }
      final ordersRes = await SupaApi.openUrl(ordersQuery);

      if (!mounted) return;
      setState(() {
        if (settingsRes is List && settingsRes.isNotEmpty) {
          final s = settingsRes.first;
          _usdRate = double.tryParse(s['usd_rate'].toString()) ?? 1.0;
          _bankAccountNumber = (s['bank_account_number'] ?? '').toString();
          _bankAccountName = (s['bank_account_name'] ?? '').toString();
          if (s['delivery_fees'] is Map) {
            final df = s['delivery_fees'] as Map;
            _deliveryFees = {
              'berber': double.tryParse((df['berber'] ?? 0).toString()) ?? 0,
              'atbara': double.tryParse((df['atbara'] ?? 0).toString()) ?? 0,
              'damar': double.tryParse((df['damar'] ?? 0).toString()) ?? 0,
              'abuhamad': double.tryParse((df['abuhamad'] ?? 0).toString()) ?? 0,
              'shendi': double.tryParse((df['shendi'] ?? 0).toString()) ?? 0,
            };
          }
        }
        if (productsRes is List) {
          _products = List<Map<String, dynamic>>.from(productsRes);
        }
        if (ordersRes is List) {
          _orders = List<Map<String, dynamic>>.from(ordersRes);
        }
        _loading = false;
        _hasError = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        if (!silent) _hasError = true;
      });
    }
  }

  double _calcProductSdg(Map<String, dynamic> p) {
    final usd = double.tryParse((p['price_usd'] ?? 0).toString()) ?? 0;
    if (_usdRate > 1 && usd > 0) {
      return (usd * _usdRate).roundToDouble();
    }
    return double.tryParse((p['price_sdg'] ?? 0).toString()) ?? 0;
  }

  void _addToCart(Map<String, dynamic> p) {
    final pid = p['id'].toString();
    final idx = _cart.indexWhere((e) => e['id'].toString() == pid);
    setState(() {
      if (idx >= 0) {
        _cart[idx]['qty'] = (_cart[idx]['qty'] as int) + 1;
      } else {
        _cart.add({
          'id': pid,
          'name': p['name'].toString(),
          'price_usd': double.tryParse((p['price_usd'] ?? 0).toString()) ?? 0,
          'price_sdg': _calcProductSdg(p),
          'image_url': (p['image_url'] ?? '').toString(),
          'qty': 1,
        });
      }
    });
    dsToast(context, 'تمت إضافة ${p['name']} للسلة');
  }

  void _changeCartQty(int idx, int delta) {
    setState(() {
      final newQty = (_cart[idx]['qty'] as int) + delta;
      if (newQty <= 0) {
        _cart.removeAt(idx);
      } else {
        _cart[idx]['qty'] = newQty;
      }
    });
  }

  double _cartSubtotal() {
    double sum = 0;
    for (final item in _cart) {
      final usd = (item['price_usd'] as double);
      final unit = (_usdRate > 1 && usd > 0)
          ? (usd * _usdRate).roundToDouble()
          : (item['price_sdg'] as double);
      sum += unit * (item['qty'] as int);
    }
    return sum;
  }

  Future<void> _pickReceipt(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final xfile = await picker.pickImage(source: source, imageQuality: 65, maxWidth: 900);
      if (xfile == null) return;
      final bytes = await xfile.readAsBytes();
      final b64 = base64Encode(bytes);
      if (!mounted) return;
      Navigator.of(context).pop();
      setState(() {
        _receiptBase64 = 'data:image/jpeg;base64,$b64';
        _receiptName = xfile.name;
      });
      dsToast(context, 'تم إرفاق صورة الإيصال بنجاح');
    } catch (_) {
      if (mounted) dsToast(context, 'تعذر اختيار الصورة');
    }
  }

  void _openReceiptSheet() {
    dsSheet(
      context,
      title: 'إرفاق إيصال التحويل البنكي',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'اختر طريقة إرفاق صورة إيصال بنك الخرطوم لإرسالها مع الطلب للإدارة:',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          SizedBox(height: 14),
          DsButton(
            label: 'تصوير الإيصال بالكاميرا',
            icon: Icons.camera_alt_rounded,
            block: true,
            onPressed: () => _pickReceipt(ImageSource.camera),
          ),
          SizedBox(height: 10),
          DsButton(
            label: 'اختيار من معرض الصور',
            icon: Icons.photo_library_rounded,
            kind: 'soft',
            block: true,
            onPressed: () => _pickReceipt(ImageSource.gallery),
          ),
        ],
      ),
    );
  }

  Future<void> _submitOrder() async {
    final name = _custNameCtrl.text.trim();
    final phone = _custPhoneCtrl.text.trim();
    if (_cart.isEmpty) {
      dsToast(context, 'السلة فارغة');
      return;
    }
    if (name.isEmpty) {
      dsToast(context, 'يرجى إدخال اسم الزبون');
      return;
    }
    if (phone.length < 9) {
      dsToast(context, 'يرجى إدخال رقم هاتف سوداني صحيح');
      return;
    }
    if (_paymentMethod == 'bank_khartoum' && _receiptBase64.isEmpty) {
      dsToast(context, 'يرجى إرفاق صورة إيصال التحويل البنكي');
      return;
    }

    setState(() => _submittingOrder = true);
    try {
      final sub = _cartSubtotal();
      final fee = _deliveryType == 'delivery' ? (_deliveryFees[_selectedCity] ?? 0) : 0.0;
      final total = sub + fee;

      final itemsPayload = _cart.map((c) {
        final usd = (c['price_usd'] as double);
        final unit = (_usdRate > 1 && usd > 0)
            ? (usd * _usdRate).roundToDouble()
            : (c['price_sdg'] as double);
        return {
          'product_id': c['id'].toString(),
          'name': c['name'].toString(),
          'qty': c['qty'],
          'unit_price': unit,
        };
      }).toList();

      final uidStr = DS.get('dmc_user_id', '').toString();
      final body = <String, dynamic>{
        'customer_name': name,
        'phone': phone,
        'items': itemsPayload,
        'delivery_type': _deliveryType,
        'city': _deliveryType == 'delivery' ? _selectedCity : 'berber',
        'delivery_fee': fee,
        'payment_method': _paymentMethod,
        'receipt_image_url': _receiptBase64,
        'total_amount': total,
        'status': 'pending',
      };
      if (uidStr.isNotEmpty) {
        final parsedUid = int.tryParse(uidStr);
        if (parsedUid != null) body['customer_id'] = parsedUid;
      }

      await SupaApi.openUrl(
        'scozqx_orders',
        method: 'POST',
        preferReturn: true,
        body: body,
      );

      if (!mounted) return;
      setState(() {
        _cart.clear();
        _receiptBase64 = '';
        _receiptName = '';
        _tabIndex = 2;
      });
      dsToast(context, 'تم إرسال طلبك بنجاح! يمكنك متابعته في طلباتي');
      _fetchAllData(silent: true);
    } catch (_) {
      if (mounted) dsToast(context, 'تعذر إرسال الطلب، تحقق من الاتصال بالإنترنت');
    } finally {
      if (mounted) setState(() => _submittingOrder = false);
    }
  }

  void _openContactSheet() {
    dsSheet(
      context,
      title: 'معلومات التواصل - DMC',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DsItem(
            emoji: '🏥',
            title: 'DIALA MEDICAL & CHEMICAL EQUIPMENT',
            subtitle: 'بربر - شمال مستشفى بربر',
          ),
          DsItem(
            emoji: '📞',
            title: 'الهواتف',
            subtitle: '0119577230 - 01174381860',
          ),
          SizedBox(height: 12),
          DsButton(
            label: 'تسجيل الخروج / تبديل الحساب',
            kind: 'soft',
            block: true,
            onPressed: () {
              DS.set('dmc_user_id', '');
              DS.set('dmc_user_email', '');
              Navigator.of(context).pop();
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => AuthScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  void _openInvoiceSheet(Map<String, dynamic> order) {
    final items = (order['items'] is List) ? order['items'] as List : [];
    final invUrl = (order['invoice_url'] ?? '').toString();
    dsSheet(
      context,
      title: 'فاتورة الطلب الرسمية',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'طلب #${order['id']}',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
              ),
              DsBadge(text: 'معتمدة', kind: 'ok'),
            ],
          ),
          SizedBox(height: 8),
          Text('العميل: ${order['customer_name']}', style: TextStyle(fontSize: 13)),
          Text('الهاتف: ${order['phone']}', style: TextStyle(fontSize: 13)),
          Divider(height: 20),
          ...items.map((it) {
            final qty = it['qty'] ?? 1;
            final price = double.tryParse((it['unit_price'] ?? 0).toString()) ?? 0;
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text('${it['name']} × $qty', style: TextStyle(fontSize: 13))),
                  Text('${(price * (qty as num)).round()} ج.س',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
            );
          }),
          Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('الإجمالي الكلي', style: TextStyle(fontWeight: FontWeight.w800)),
              Text(
                '${order['total_amount']} ج.س',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  color: Color(0xFF1E62B5),
                ),
              ),
            ],
          ),
          if (invUrl.startsWith('data:image') || invUrl.startsWith('http')) ...[
            SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: _buildImageFromStr(invUrl, height: 180),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildImageFromStr(String src, {double height = 110}) {
    if (src.startsWith('data:image')) {
      try {
        final b64 = src.split(',').last;
        return Image.memory(
          base64Decode(b64),
          height: height,
          width: double.infinity,
          fit: BoxFit.cover,
        );
      } catch (_) {}
    } else if (src.startsWith('http')) {
      return Image.network(
        src,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _placeholderImg(height),
      );
    }
    return _placeholderImg(height);
  }

  Widget _placeholderImg(double height) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF0EA5E9).withValues(alpha: 0.12),
            Color(0xFF10B981).withValues(alpha: 0.12),
          ],
        ),
      ),
      alignment: Alignment.center,
      child: Icon(Icons.medical_services_rounded, size: 40, color: Color(0xFF1E62B5)),
    );
  }

  Widget _buildHomeTab() {
    final q = _searchCtrl.text.trim().toLowerCase();
    final filtered = _products.where((p) {
      if (q.isEmpty) return true;
      return (p['name'] ?? '').toString().toLowerCase().contains(q);
    }).toList();

    final cartQty = _cart.fold<int>(0, (s, e) => s + (e['qty'] as int));

    return RefreshIndicator(
      onRefresh: () => _fetchAllData(),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DsHero(
            title: 'المنتجات الطبية',
            subtitle: 'سعر الصرف المحدث: ${_usdRate.toStringAsFixed(0)} ج.س للدولار',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    IconButton(
                      onPressed: () => setState(() => _tabIndex = 1),
                      icon: Icon(Icons.shopping_cart_rounded, color: Colors.white),
                    ),
                    if (cartQty > 0)
                      Positioned(
                        top: 2,
                        left: 2,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '$cartQty',
                            style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                  ],
                ),
                IconButton(
                  onPressed: _openContactSheet,
                  icon: Icon(Icons.info_outline_rounded, color: Colors.white),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                DsField(
                  controller: _searchCtrl,
                  label: 'بحث في المنتجات',
                  hint: 'ابحث عن جهاز أو مستهلك طبي...',
                  onChanged: (_) => setState(() {}),
                ),
                SizedBox(height: 14),
                if (_loading)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_hasError)
                  DsEmpty(
                    emoji: '📡',
                    title: 'تعذر تحميل المنتجات',
                    text: 'تحقق من اتصال الإنترنت ثم أعد المحاولة',
                    actionLabel: 'إعادة المحاولة',
                    onAction: () => _fetchAllData(),
                  )
                else if (filtered.isEmpty)
                  DsEmpty(
                    emoji: '🔍',
                    title: 'لا توجد منتجات مطابقة',
                    text: 'جرب البحث بكلمة أخرى أو أعد التحديث',
                    actionLabel: 'عرض الكل',
                    onAction: () {
                      _searchCtrl.clear();
                      setState(() {});
                    },
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: filtered.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.72,
                    ),
                    itemBuilder: (_, i) {
                      final p = filtered[i];
                      final sdg = _calcProductSdg(p);
                      final usd = double.tryParse((p['price_usd'] ?? 0).toString()) ?? 0;
                      final img = (p['image_url'] ?? '').toString();
                      return DsFade(
                        index: i,
                        child: DsCard(
                          padding: EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: _buildImageFromStr(img, height: 96),
                              ),
                              SizedBox(height: 8),
                              Text(
                                (p['name'] ?? '').toString(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                              ),
                              Spacer(),
                              Text(
                                '${sdg.toStringAsFixed(0)} ج.س',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 15,
                                  color: Color(0xFF1E62B5),
                                ),
                              ),
                              Text(
                                '(\$${usd.toStringAsFixed(2)})',
                                style: TextStyle(fontSize: 11, color: Colors.black54),
                              ),
                              SizedBox(height: 6),
                              DsButton(
                                label: 'أضف للسلة',
                                icon: Icons.add_shopping_cart_rounded,
                                block: true,
                                onPressed: () => _addToCart(p),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartTab() {
    if (_cart.isEmpty) {
      return Column(
        children: [
          DsTopBar(title: 'سلة المشتريات'),
          Expanded(
            child: Center(
              child: DsEmpty(
                emoji: '🛒',
                title: 'السلة فارغة حالياً',
                text: 'أضف المعدات والمستهلكات الطبية من الشاشة الرئيسية لإتمام طلبك',
                actionLabel: 'تصفح المنتجات',
                onAction: () => setState(() => _tabIndex = 0),
              ),
            ),
          ),
        ],
      );
    }

    final sub = _cartSubtotal();
    final fee = _deliveryType == 'delivery' ? (_deliveryFees[_selectedCity] ?? 0) : 0.0;
    final total = sub + fee;

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        DsTopBar(
          title: 'سلة المشتريات وإتمام الطلب',
          actions: [
            TextButton(
              onPressed: () => setState(() => _cart.clear()),
              child: Text('إفراغ'),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DsSection(title: 'المنتجات المختارة'),
              SizedBox(height: 8),
              DsCard(
                child: Column(
                  children: List.generate(_cart.length, (i) {
                    final item = _cart[i];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(item['name'], style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      subtitle: Text('الكمية: ${item['qty']}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => _changeCartQty(i, -1),
                            icon: Icon(Icons.remove_circle_outline),
                          ),
                          Text('${item['qty']}', style: TextStyle(fontWeight: FontWeight.w800)),
                          IconButton(
                            onPressed: () => _changeCartQty(i, 1),
                            icon: Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: 16),
              DsSection(title: 'بيانات الزبون والاستلام'),
              SizedBox(height: 8),
              DsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DsField(
                      controller: _custNameCtrl,
                      label: 'اسم الزبون الكامل',
                      hint: 'مثال: د. سارة عوض الكريم',
                    ),
                    SizedBox(height: 12),
                    DsField(
                      controller: _custPhoneCtrl,
                      label: 'رقم الهاتف السوداني',
                      hint: '0912345678',
                      keyboard: TextInputType.phone,
                    ),
                    SizedBox(height: 14),
                    Text('طريقة الاستلام', style: TextStyle(fontSize: 12, color: Colors.black54)),
                    SizedBox(height: 6),
                    DsChips(
                      items: ['استلام من المحل', 'توصيل للمدينة'],
                      index: _deliveryType == 'pickup' ? 0 : 1,
                      onChanged: (i) => setState(() => _deliveryType = i == 0 ? 'pickup' : 'delivery'),
                    ),
                    if (_deliveryType == 'delivery') ...[
                      SizedBox(height: 12),
                      Text('اختر المدينة', style: TextStyle(fontSize: 12, color: Colors.black54)),
                      SizedBox(height: 6),
                      DropdownButtonFormField<String>(
                        initialValue: _selectedCity,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                        items: _cityNames.entries.map((e) {
                          final cityFee = _deliveryFees[e.key] ?? 0;
                          return DropdownMenuItem(
                            value: e.key,
                            child: Text('${e.value} (${cityFee.toStringAsFixed(0)} ج.س)'),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedCity = val);
                        },
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: 16),
              DsSection(title: 'طريقة الدفع'),
              SizedBox(height: 8),
              DsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DsChips(
                      items: ['الدفع عند الاستلام', 'تحويل بنك الخرطوم'],
                      index: _paymentMethod == 'cod' ? 0 : 1,
                      onChanged: (i) => setState(() => _paymentMethod = i == 0 ? 'cod' : 'bank_khartoum'),
                    ),
                    if (_paymentMethod == 'bank_khartoum') ...[
                      SizedBox(height: 12),
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Color(0xFF0EA5E9).withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Color(0xFF1E62B5).withValues(alpha: 0.4)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                DsBadge(text: 'حساب بنك الخرطوم المعتمد', kind: 'ok'),
                                TextButton(
                                  onPressed: () {
                                    Clipboard.setData(ClipboardData(text: _bankAccountNumber));
                                    dsToast(context, 'تم نسخ رقم الحساب');
                                  },
                                  child: Text('نسخ الرقم'),
                                ),
                              ],
                            ),
                            Text('رقم الحساب: $_bankAccountNumber',
                                style: TextStyle(fontWeight: FontWeight.w800)),
                            Text('اسم الحساب: $_bankAccountName',
                                style: TextStyle(fontWeight: FontWeight.w700)),
                            SizedBox(height: 10),
                            DsButton(
                              label: _receiptBase64.isEmpty
                                  ? 'تصوير أو اختيار إيصال التحويل'
                                  : 'تم إرفاق الإيصال ($_receiptName)',
                              icon: Icons.receipt_long_rounded,
                              kind: _receiptBase64.isEmpty ? 'soft' : 'primary',
                              block: true,
                              onPressed: _openReceiptSheet,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: 16),
              DsCard(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('مجموع المنتجات'),
                        Text('${sub.toStringAsFixed(0)} ج.س',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                      ],
                    ),
                    SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('رسوم التوصيل'),
                        Text('${fee.toStringAsFixed(0)} ج.س',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                      ],
                    ),
                    Divider(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('الإجمالي الكلي', style: TextStyle(fontWeight: FontWeight.w900)),
                        Text(
                          '${total.toStringAsFixed(0)} ج.س',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            color: Color(0xFF1E62B5),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              DsButton(
                label: _submittingOrder ? 'جاري إرسال الطلب...' : 'تأكيد وإرسال الطلب',
                icon: Icons.send_rounded,
                block: true,
                onPressed: _submittingOrder ? null : _submitOrder,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersTab() {
    final filterKeys = ['all', 'pending', 'confirmed', 'delivered'];
    final currentKey = filterKeys[_orderFilterIdx];
    final filtered = _orders.where((o) {
      if (currentKey == 'all') return true;
      return (o['status'] ?? '') == currentKey;
    }).toList();

    return RefreshIndicator(
      onRefresh: () => _fetchAllData(),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DsTopBar(
            title: 'طلباتي',
            actions: [
              TextButton(onPressed: _openContactSheet, child: Text('الدعم')),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                DsChips(
                  items: ['الكل', 'قيد الانتظار', 'مؤكد', 'تم التوصيل'],
                  index: _orderFilterIdx,
                  onChanged: (i) => setState(() => _orderFilterIdx = i),
                ),
                SizedBox(height: 14),
                if (filtered.isEmpty)
                  DsEmpty(
                    emoji: '📦',
                    title: 'لا توجد طلبات في هذا القسم',
                    text: 'ستظهر هنا طلباتك وحالتها وفواتير الإدارة فور إرسالها',
                  )
                else
                  ...List.generate(filtered.length, (i) {
                    final o = filtered[i];
                    final status = (o['status'] ?? 'pending').toString();
                    String statusLbl = 'قيد الانتظار';
                    String badgeKind = 'warn';
                    if (status == 'confirmed') {
                      statusLbl = 'مؤكد من الإدارة';
                      badgeKind = 'ok';
                    } else if (status == 'preparing') {
                      statusLbl = 'جاري التجهيز';
                    } else if (status == 'shipped') {
                      statusLbl = 'تم الشحن';
                      badgeKind = 'ok';
                    } else if (status == 'delivered') {
                      statusLbl = 'تم التوصيل';
                      badgeKind = 'ok';
                    } else if (status == 'cancelled') {
                      statusLbl = 'ملغي';
                      badgeKind = 'bad';
                    }

                    final invUrl = (o['invoice_url'] ?? '').toString();
                    final cityKey = (o['city'] ?? 'berber').toString();
                    final cityLbl = o['delivery_type'] == 'pickup'
                        ? 'استلام من المحل'
                        : (_cityNames[cityKey] ?? cityKey);

                    return DsFade(
                      index: i,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: DsCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('طلب #${o['id']}',
                                      style: TextStyle(fontWeight: FontWeight.w800)),
                                  DsBadge(text: statusLbl, kind: badgeKind),
                                ],
                              ),
                              SizedBox(height: 8),
                              Text('الاستلام: $cityLbl',
                                  style: TextStyle(fontSize: 12, color: Colors.black54)),
                              Text(
                                'الدفع: ${o['payment_method'] == 'cod' ? 'عند الاستلام' : 'بنك الخرطوم'}',
                                style: TextStyle(fontSize: 12, color: Colors.black54),
                              ),
                              Divider(height: 18),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${o['total_amount']} ج.س',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF1E62B5),
                                    ),
                                  ),
                                  if (invUrl.isNotEmpty)
                                    DsButton(
                                      label: 'عرض الفاتورة',
                                      icon: Icons.receipt_rounded,
                                      kind: 'soft',
                                      onPressed: () => _openInvoiceSheet(o),
                                    )
                                  else
                                    Text(
                                      'بانتظار تأكيد الإدارة',
                                      style: TextStyle(fontSize: 11, color: Colors.black45),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: IndexedStack(
          index: _tabIndex,
          children: [
            _buildHomeTab(),
            _buildCartTab(),
            _buildOrdersTab(),
          ],
        ),
        bottomNavigationBar: DsNav(
          index: _tabIndex,
          onChanged: (i) => setState(() => _tabIndex = i),
          items: [
            DsNavItem('الرئيسية', Icons.home_rounded),
            DsNavItem('السلة', Icons.shopping_cart_rounded),
            DsNavItem('طلباتي', Icons.receipt_long_rounded),
          ],
        ),
      ),
    );
  }
}

// ===== نظام التصميم الجاهز (يُضاف تلقائياً) =====
class DsPal {
  final Color p;
  final Color p2;
  final Color bg;
  final Color sf;
  final Color sf2;
  final Color tx;
  final Color mu;
  final Color ln;
  final bool dark;
  DsPal(this.p, this.p2, this.bg, this.sf, this.sf2, this.tx, this.mu, this.ln, this.dark);

  static DsPal of(BuildContext context) {
    final t = Theme.of(context);
    final d = t.brightness == Brightness.dark;
    final p = t.colorScheme.primary;
    final h = HSLColor.fromColor(p);
    final p2 = h.withHue((h.hue + 38) % 360).toColor();
    return DsPal(
      p,
      p2,
      t.scaffoldBackgroundColor,
      d ? const Color(0xFF141B32) : const Color(0xFFFFFFFF),
      d ? const Color(0xFF1C2540) : const Color(0xFFEEF1F8),
      d ? const Color(0xFFEEF2FF) : const Color(0xFF0F172A),
      d ? const Color(0xFF97A3C7) : const Color(0xFF64748B),
      d ? const Color(0x1FFFFFFF) : const Color(0x140F172A),
      d,
    );
  }

  LinearGradient get grad => LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [p, p2],
      );

  List<BoxShadow> get shadow => [
        BoxShadow(
          color: Color(dark ? 0x66000000 : 0x1A283C5A),
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
      ];
}

class DsTheme {
  static ThemeData build(double hue, bool dark) {
    final p = HSLColor.fromAHSL(1.0, hue % 360, 0.86, dark ? 0.66 : 0.52).toColor();
    final scheme = ColorScheme.fromSeed(
      seedColor: p,
      brightness: dark ? Brightness.dark : Brightness.light,
    ).copyWith(primary: p);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark ? const Color(0xFF0B1020) : const Color(0xFFF3F5FB),
    );
  }
}

class DsApp extends StatelessWidget {
  final Widget home;
  final double hue;
  final String title;
  const DsApp({super.key, required this.home, this.hue = 250, this.title = 'App'});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      debugShowCheckedModeBanner: false,
      theme: DsTheme.build(hue, false),
      darkTheme: DsTheme.build(hue, true),
      themeMode: ThemeMode.system,
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child ?? const SizedBox.shrink(),
      ),
      home: home,
    );
  }
}

class DsHero extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? big;
  final Widget? trailing;
  const DsHero({super.key, required this.title, this.subtitle, this.big, this.trailing});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    final top = MediaQuery.of(context).padding.top;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(22, top + 26, 22, 38),
      decoration: BoxDecoration(
        gradient: c.grad,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(34),
          bottomRight: Radius.circular(34),
        ),
        boxShadow: [BoxShadow(color: c.p.withAlpha(90), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(subtitle!, style: const TextStyle(color: Color(0xE6FFFFFF), fontSize: 14)),
                  ),
                if (big != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(big!, style: const TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.w800)),
                  ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class DsTopBar extends StatelessWidget {
  final String title;
  final List<Widget> actions;
  final VoidCallback? onBack;
  const DsTopBar({super.key, required this.title, this.actions = const [], this.onBack});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    final top = MediaQuery.of(context).padding.top;
    return Container(
      padding: EdgeInsets.fromLTRB(16, top + 12, 16, 12),
      decoration: BoxDecoration(
        color: c.sf,
        border: Border(bottom: BorderSide(color: c.ln)),
      ),
      child: Row(
        children: [
          if (onBack != null)
            GestureDetector(
              onTap: onBack,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 12),
                child: Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: c.tx),
              ),
            ),
          Expanded(child: Text(title, style: TextStyle(color: c.tx, fontSize: 19, fontWeight: FontWeight.w800))),
          ...actions,
        ],
      ),
    );
  }
}

class DsCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final EdgeInsets margin;
  const DsCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.only(bottom: 12),
  });

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    return Padding(
      padding: margin,
      child: Container(
        decoration: BoxDecoration(
          color: c.sf,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.ln),
          boxShadow: c.shadow,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}

class DsItem extends StatelessWidget {
  final String? emoji;
  final IconData? icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  const DsItem({super.key, this.emoji, this.icon, required this.title, this.subtitle, this.trailing, this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    return DsCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: c.p.withAlpha(36), borderRadius: BorderRadius.circular(15)),
            child: emoji != null
                ? Text(emoji!, style: const TextStyle(fontSize: 22))
                : Icon(icon ?? Icons.circle, color: c.p),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.tx, fontWeight: FontWeight.w700, fontSize: 15)),
                if (subtitle != null) Text(subtitle!, style: TextStyle(color: c.mu, fontSize: 12)),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class DsStat extends StatelessWidget {
  final String label;
  final String value;
  final String? emoji;
  const DsStat({super.key, required this.label, required this.value, this.emoji});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: c.sf,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.ln),
        boxShadow: c.shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text((emoji ?? '') + (emoji == null ? '' : '  ') + label, style: TextStyle(color: c.mu, fontSize: 12)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(color: c.tx, fontSize: 26, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class DsStats extends StatelessWidget {
  final List<DsStat> items;
  const DsStats({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, cons) {
      final w = (cons.maxWidth - 10) / 2;
      return Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [for (final s in items) SizedBox(width: w, child: s)],
      );
    });
  }
}

class DsButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final String kind;
  final bool block;
  const DsButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.kind = 'primary',
    this.block = true,
  });

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    final r = BorderRadius.circular(16);
    BoxDecoration deco;
    Color fg;
    switch (kind) {
      case 'soft':
        deco = BoxDecoration(color: c.p.withAlpha(36), borderRadius: r);
        fg = c.p;
        break;
      case 'ghost':
        deco = BoxDecoration(border: Border.all(color: c.ln, width: 1.5), borderRadius: r);
        fg = c.tx;
        break;
      case 'danger':
        deco = BoxDecoration(color: const Color(0xFFE11D48), borderRadius: r);
        fg = Colors.white;
        break;
      default:
        deco = BoxDecoration(
          gradient: c.grad,
          borderRadius: r,
          boxShadow: [BoxShadow(color: c.p.withAlpha(80), blurRadius: 18, offset: const Offset(0, 8))],
        );
        fg = Colors.white;
    }
    return Opacity(
      opacity: onPressed == null ? 0.5 : 1.0,
      child: Container(
        decoration: deco,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: r,
            onTap: onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
              child: Row(
                mainAxisSize: block ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: Icon(icon, color: fg, size: 20),
                    ),
                  Text(label, style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 16)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DsChips extends StatelessWidget {
  final List<String> items;
  final int index;
  final ValueChanged<int> onChanged;
  const DsChips({super.key, required this.items, required this.index, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final sel = i == index;
          return GestureDetector(
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: sel ? c.p : c.sf,
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: sel ? c.p : c.ln),
              ),
              child: Text(
                items[i],
                style: TextStyle(color: sel ? Colors.white : c.mu, fontWeight: FontWeight.w600),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DsSection extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  const DsSection({super.key, required this.title, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 18, 4, 10),
      child: Row(
        children: [
          Expanded(child: Text(title, style: TextStyle(color: c.tx, fontSize: 17, fontWeight: FontWeight.w800))),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              child: Text(action!, style: TextStyle(color: c.p, fontSize: 13, fontWeight: FontWeight.w700)),
            ),
        ],
      ),
    );
  }
}

class DsBadge extends StatelessWidget {
  final String text;
  final String kind;
  const DsBadge({super.key, required this.text, this.kind = 'info'});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    Color f;
    switch (kind) {
      case 'ok':
        f = const Color(0xFF16A34A);
        break;
      case 'bad':
        f = const Color(0xFFE11D48);
        break;
      case 'warn':
        f = const Color(0xFFF59E0B);
        break;
      default:
        f = c.p;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 3),
      decoration: BoxDecoration(color: f.withAlpha(36), borderRadius: BorderRadius.circular(99)),
      child: Text(text, style: TextStyle(color: f, fontSize: 12, fontWeight: FontWeight.w700)),
    );
  }
}

class DsProgress extends StatelessWidget {
  final double value;
  const DsProgress({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(9),
      child: Container(
        height: 8,
        color: c.sf2,
        alignment: AlignmentDirectional.centerStart,
        child: FractionallySizedBox(
          widthFactor: value.clamp(0.0, 1.0).toDouble(),
          child: Container(decoration: BoxDecoration(gradient: c.grad)),
        ),
      ),
    );
  }
}

class DsField extends StatelessWidget {
  final TextEditingController? controller;
  final String label;
  final String? hint;
  final TextInputType? keyboard;
  final bool obscure;
  final int maxLines;
  final ValueChanged<String>? onChanged;
  const DsField({
    super.key,
    this.controller,
    required this.label,
    this.hint,
    this.keyboard,
    this.obscure = false,
    this.maxLines = 1,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        obscureText: obscure,
        maxLines: obscure ? 1 : maxLines,
        onChanged: onChanged,
        style: TextStyle(color: c.tx),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          filled: true,
          fillColor: c.sf2,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: c.p, width: 1.6),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }
}

class DsEmpty extends StatelessWidget {
  final String emoji;
  final String title;
  final String? text;
  final String? actionLabel;
  final VoidCallback? onAction;
  const DsEmpty({super.key, this.emoji = '📭', required this.title, this.text, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 42, horizontal: 16),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 58)),
          const SizedBox(height: 8),
          Text(title, textAlign: TextAlign.center, style: TextStyle(color: c.tx, fontSize: 17, fontWeight: FontWeight.w800)),
          if (text != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(text!, textAlign: TextAlign.center, style: TextStyle(color: c.mu)),
            ),
          if (actionLabel != null)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: DsButton(label: actionLabel!, onPressed: onAction, block: false),
            ),
        ],
      ),
    );
  }
}

class DsFab extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  const DsFab({super.key, this.icon = Icons.add, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        gradient: c.grad,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [BoxShadow(color: c.p.withAlpha(100), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onPressed,
          child: Center(child: Icon(icon, color: Colors.white, size: 28)),
        ),
      ),
    );
  }
}

class DsNavItem {
  final String label;
  final IconData icon;
  const DsNavItem(this.label, this.icon);
}

class DsNav extends StatelessWidget {
  final List<DsNavItem> items;
  final int index;
  final ValueChanged<int> onChanged;
  const DsNav({super.key, required this.items, required this.index, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final c = DsPal.of(context);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: c.sf,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: c.ln),
            boxShadow: c.shadow,
          ),
          child: Row(
            children: [
              for (int i = 0; i < items.length; i++)
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onChanged(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOut,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: i == index ? c.p.withAlpha(40) : Colors.transparent,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(items[i].icon, size: 22, color: i == index ? c.p : c.mu),
                          const SizedBox(height: 2),
                          Text(
                            items[i].label,
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: i == index ? c.p : c.mu),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class DsFade extends StatelessWidget {
  final int index;
  final Widget child;
  const DsFade({super.key, this.index = 0, required this.child});

  @override
  Widget build(BuildContext context) {
    final n = index > 10 ? 10 : index;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 380 + n * 60),
      curve: Curves.easeOutCubic,
      builder: (context, v, w) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, (1 - v) * 18), child: w),
      ),
      child: child,
    );
  }
}

Future<T?> dsSheet<T>(BuildContext context, {required String title, required Widget child}) {
  final c = DsPal.of(context);
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: c.sf,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
    ),
    builder: (ctx) => Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 10, 20, MediaQuery.of(ctx).viewInsets.bottom + 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 5,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(color: c.ln, borderRadius: BorderRadius.circular(9)),
                ),
              ),
              Text(title, style: TextStyle(color: c.tx, fontSize: 19, fontWeight: FontWeight.w800)),
              const SizedBox(height: 14),
              child,
            ],
          ),
        ),
      ),
    ),
  );
}

void dsToast(BuildContext context, String msg) {
  final c = DsPal.of(context);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          msg,
          textAlign: TextAlign.center,
          style: TextStyle(color: c.dark ? const Color(0xFF0B1020) : Colors.white, fontWeight: FontWeight.w700),
        ),
        backgroundColor: c.tx,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(24, 0, 24, 100),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
        duration: const Duration(milliseconds: 2200),
      ),
    );
}

void dsUndo(BuildContext context, String msg, VoidCallback onUndo) {
  final c = DsPal.of(context);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          msg,
          style: TextStyle(color: c.dark ? const Color(0xFF0B1020) : Colors.white, fontWeight: FontWeight.w700),
        ),
        backgroundColor: c.tx,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 100),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        action: SnackBarAction(label: 'تراجع', textColor: c.p, onPressed: onUndo),
        duration: const Duration(seconds: 4),
      ),
    );
}

Future<bool> dsConfirm(BuildContext context, String title, String text) async {
  final c = DsPal.of(context);
  final r = await showDialog<bool>(
    context: context,
    builder: (ctx) => Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: c.sf,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(title, style: TextStyle(color: c.tx, fontWeight: FontWeight.w800)),
        content: Text(text, style: TextStyle(color: c.mu)),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('إلغاء')),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('تأكيد', style: TextStyle(color: c.p, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    ),
  );
  return r ?? false;
}


// ===== مخزن DS (يُضاف تلقائياً) =====
class DS {
  static Map<String, dynamic>? _m;
  static dsio.File? _f;
  static dsio.File _file() {
    if (_f != null) return _f!;
    try {
      final d = dsio.Directory(dsio.Directory.systemTemp.parent.path + '/app_flutter');
      if (!d.existsSync()) d.createSync(recursive: true);
      _f = dsio.File(d.path + '/ds_store.json');
    } catch (_) {
      _f = dsio.File(dsio.Directory.systemTemp.path + '/ds_store.json');
    }
    return _f!;
  }
  static Map<String, dynamic> _all() {
    if (_m != null) return _m!;
    _m = <String, dynamic>{};
    try {
      final f = _file();
      if (f.existsSync()) {
        final v = dsjs.jsonDecode(f.readAsStringSync());
        if (v is Map) _m = Map<String, dynamic>.from(v);
      }
    } catch (_) {}
    return _m!;
  }
  static void _save() {
    try { _file().writeAsStringSync(dsjs.jsonEncode(_m ?? <String, dynamic>{})); } catch (_) {}
  }
  static dynamic get(String key, [dynamic def]) => _all()[key] ?? def;
  static void set(String key, dynamic val) {
    if (val == null) { _all().remove(key); } else { _all()[key] = val; }
    _save();
  }
  static void remove(String key) => set(key, null);
  static bool has(String key) => _all().containsKey(key);
  static void clear() { _m = <String, dynamic>{}; _save(); }
}


// ===== تحديث التطبيق (يُضاف تلقائياً) =====
const int _apkCur = 1;
const String _apkUrl = 'https://raw.githubusercontent.com/alkahlizero564-sudo/apk-app/main/apps/dmcmedicalcu0diz/update.json';

void runApp(apkw.Widget app) => apkw.runApp(ApkUpdateGate(child: app));

class ApkUpdateGate extends apkw.StatefulWidget {
  final apkw.Widget child;
  const ApkUpdateGate({super.key, required this.child});

  @override
  apkw.State<ApkUpdateGate> createState() => _ApkUpdateGateState();
}

class _ApkUpdateGateState extends apkw.State<ApkUpdateGate> {
  Map<String, dynamic>? _u;

  @override
  void initState() {
    super.initState();
    apkas.Timer(const Duration(seconds: 3), _check);
  }

  apkio.File _skipFile() => apkio.File(apkio.Directory.systemTemp.path + '/apk_upd_skip.txt');

  Future<bool> _skipped(int code) async {
    try {
      final s = await _skipFile().readAsString();
      final p = s.split('|');
      if (p.length == 2 && p[0] == code.toString()) {
        final t = int.tryParse(p[1]) ?? 0;
        return DateTime.now().millisecondsSinceEpoch - t < 86400000;
      }
    } catch (_) {}
    return false;
  }

  Future<void> _later(int code) async {
    try {
      await _skipFile().writeAsString(code.toString() + '|' + DateTime.now().millisecondsSinceEpoch.toString());
    } catch (_) {}
  }

  Future<void> _check() async {
    try {
      final c = apkio.HttpClient();
      c.connectionTimeout = const Duration(seconds: 8);
      final req = await c.getUrl(Uri.parse(_apkUrl + '?t=' + DateTime.now().millisecondsSinceEpoch.toString()));
      final res = await req.close();
      if (res.statusCode != 200) return;
      final body = await res.transform(apkjs.utf8.decoder).join();
      final j = apkjs.jsonDecode(body);
      if (j is! Map<String, dynamic>) return;
      final code = (j['code'] is num) ? (j['code'] as num).toInt() : 0;
      if (code <= _apkCur || j['url'] is! String) return;
      if (j['force'] != true && await _skipped(code)) return;
      if (mounted) setState(() => _u = j);
    } catch (_) {}
  }

  @override
  apkw.Widget build(apkw.BuildContext context) {
    final u = _u;
    return apkw.Directionality(
      textDirection: apkw.TextDirection.rtl,
      child: apkw.Stack(
        textDirection: apkw.TextDirection.rtl,
        fit: apkw.StackFit.expand,
        children: [
          widget.child,
          if (u != null) _overlay(u),
        ],
      ),
    );
  }

  apkw.Widget _overlay(Map<String, dynamic> u) {
    final force = u['force'] == true;
    final name = (u['name'] ?? u['code']).toString();
    final notes = (u['notes'] ?? '').toString();
    final code = (u['code'] is num) ? (u['code'] as num).toInt() : 0;
    return apkw.Container(
      color: const apkw.Color(0xA3020617),
      alignment: apkw.Alignment.bottomCenter,
      child: apkw.Container(
        width: double.infinity,
        padding: const apkw.EdgeInsets.fromLTRB(20, 22, 20, 34),
        decoration: const apkw.BoxDecoration(
          color: apkw.Color(0xFFFFFFFF),
          borderRadius: apkw.BorderRadius.only(
            topLeft: apkw.Radius.circular(28),
            topRight: apkw.Radius.circular(28),
          ),
        ),
        child: apkw.DefaultTextStyle(
          style: const apkw.TextStyle(
            color: apkw.Color(0xFF0F172A),
            fontSize: 14,
            fontWeight: apkw.FontWeight.normal,
            decoration: apkw.TextDecoration.none,
          ),
          child: apkw.Column(
            mainAxisSize: apkw.MainAxisSize.min,
            crossAxisAlignment: apkw.CrossAxisAlignment.start,
            children: [
              apkw.Text(
                force ? 'تحديث مطلوب' : 'يتوفر إصدار جديد',
                style: const apkw.TextStyle(fontSize: 19, fontWeight: apkw.FontWeight.w800),
              ),
              const apkw.SizedBox(height: 8),
              apkw.Text(
                'الإصدار ' + name + (notes.isEmpty ? '' : '\n\n' + notes),
                style: const apkw.TextStyle(color: apkw.Color(0xFF475569), height: 1.7),
              ),
              const apkw.SizedBox(height: 16),
              _btn('⬇ تحميل التحديث', const apkw.Color(0xFF2563EB), const apkw.Color(0xFFFFFFFF), () {
                apkul.launchUrl(Uri.parse(u['url'] as String), mode: apkul.LaunchMode.externalApplication);
              }),
              if (!force) ...[
                const apkw.SizedBox(height: 10),
                _btn('لاحقاً', const apkw.Color(0xFFE2E8F0), const apkw.Color(0xFF0F172A), () {
                  _later(code);
                  setState(() => _u = null);
                }),
              ],
            ],
          ),
        ),
      ),
    );
  }

  apkw.Widget _btn(String t, apkw.Color bg, apkw.Color fg, void Function() f) {
    return apkw.GestureDetector(
      onTap: f,
      child: apkw.Container(
        width: double.infinity,
        padding: const apkw.EdgeInsets.symmetric(vertical: 14),
        decoration: apkw.BoxDecoration(color: bg, borderRadius: apkw.BorderRadius.circular(16)),
        child: apkw.Text(
          t,
          textAlign: apkw.TextAlign.center,
          style: apkw.TextStyle(color: fg, fontSize: 16, fontWeight: apkw.FontWeight.w700),
        ),
      ),
    );
  }
}
