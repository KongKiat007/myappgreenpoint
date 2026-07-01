import 'package:flutter/material.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 3; // Start on Profile tab (as requested)
  int _xp = 350;
  int _level = 5;
  int _streakDays = 12;
  String _username = 'Mr. G';
  int _avatarIndex = 0; // 0: Boy Hoodie, 1: Miss Leaf, 2: Eco Sprout, 3: Solar Buddy
  Color _hoodieColor = const Color(0xFF2E7D32);
  Color _hairColor = const Color(0xFF3E2723);
  int _notificationsCount = 2;

  // Transaction history list in State to allow additions/redemptions
  List<Map<String, dynamic>> _history = [
    {
      'title': 'สแกน QR code ที่ร้านกระเจี๊ยบ',
      'subtitle': '02/09/2568  •  14:32  •  Cha-ji Coffee',
      'xp': 10,
      'icon': Icons.qr_code_scanner,
      'iconColor': const Color(0xFF2E7D32),
      'bgColor': const Color(0xFFE8F5E9),
    },
    {
      'title': 'สแกน QR code ที่ร้านลูกชิ้นอ้วน',
      'subtitle': '01/09/2568  •  10:18  •  ร้านลูกชิ้นอ้วน',
      'xp': 5,
      'icon': Icons.qr_code,
      'iconColor': const Color(0xFF2E7D32),
      'bgColor': const Color(0xFFE8F5E9),
    },
    {
      'title': 'แลกกระบอกน้ำตราหมี',
      'subtitle': '03/08/2568  •  17:45  •  GreenPoint Shop',
      'xp': -50,
      'icon': Icons.card_giftcard,
      'iconColor': Colors.red,
      'bgColor': const Color(0xFFFFEBEE),
    },
    {
      'title': 'โบนัสกิจกรรม แต้ม x2',
      'subtitle': '28/07/2568  •  09:20  •  งาน Green Life',
      'xp': 20,
      'icon': Icons.star_border,
      'iconColor': const Color(0xFF2E7D32),
      'bgColor': const Color(0xFFE8F5E9),
    },
  ];

  // List of achievement badges
  final List<Map<String, dynamic>> _achievements = [
    {
      'name': 'Eco Starter',
      'icon': Icons.eco,
      'description': 'เริ่มต้นใช้งานแอปพลิเคชันรักษ์โลก',
      'unlocked': true,
      'color': const Color(0xFFD4AF37),
    },
    {
      'name': 'Green Shopper',
      'icon': Icons.shopping_bag,
      'description': 'ช้อปปิ้งสินค้าเป็นมิตรต่อสิ่งแวดล้อม 5 ครั้ง',
      'unlocked': true,
      'color': const Color(0xFFCD7F32),
    },
    {
      'name': 'Eco Explorer',
      'icon': Icons.map,
      'description': 'สแกน QR code นอกสถานที่ครบ 3 แหล่ง',
      'unlocked': true,
      'color': const Color(0xFFC0C0C0),
    },
    {
      'name': 'No Plastic',
      'icon': Icons.card_giftcard,
      'description': 'ปฏิเสธรับถุงพลาสติกสะสมแต้ม',
      'unlocked': true,
      'color': const Color(0xFFFFD700),
    },
    {
      'name': 'Eco Hero',
      'icon': Icons.lock,
      'description': 'ช่วยโลกสะสมแต้มครบ 1,000 XP (ล็อกอยู่)',
      'unlocked': false,
      'color': Colors.grey,
    },
  ];

  void _addXP(int value, String title, String store, IconData icon, Color iconColor, Color bgColor) {
    setState(() {
      _xp += value;
      // Handle level up if XP >= 500
      if (_xp >= 500) {
        _xp -= 500;
        _level += 1;
        _showLevelUpDialog();
      } else if (_xp < 0) {
        _xp = 0; // prevent negative total XP
      }

      // Add to transaction history
      final now = DateTime.now();
      final dateString = "${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year + 543}";
      final timeString = "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

      _history.insert(0, {
        'title': title,
        'subtitle': '$dateString  •  $timeString  •  $store',
        'xp': value,
        'icon': icon,
        'iconColor': iconColor,
        'bgColor': bgColor,
      });
    });
  }

  void _showLevelUpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.stars, color: Colors.amber, size: 28),
            SizedBox(width: 8),
            Text('ยินดีด้วย! Level Up'),
          ],
        ),
        content: Text(
          'คุณได้เลื่อนระดับเป็น Level $_level สำเร็จแล้ว! มาร่วมรักษ์โลกด้วยกันต่อเลย',
          style: const TextStyle(fontSize: 15),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ลุยต่อเลย!', style: TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // Display dialog to change username
  void _changeNameDialog() {
    final textController = TextEditingController(text: _username);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('แก้ไขชื่อผู้ใช้'),
        content: TextField(
          controller: textController,
          decoration: const InputDecoration(
            hintText: 'กรอกชื่อผู้ใช้ใหม่',
            border: OutlineInputBorder(),
          ),
          maxLength: 15,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E7D32), foregroundColor: Colors.white),
            onPressed: () {
              if (textController.text.trim().isNotEmpty) {
                setState(() {
                  _username = textController.text.trim();
                });
                Navigator.pop(context);
              }
            },
            child: const Text('บันทึก'),
          ),
        ],
      ),
    );
  }

  // Choose preset avatar profile pictures
  void _changeAvatarOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'เลือกรูปโปรไฟล์ของคุณ 👤',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _avatarSelectionItem(0, 'Mr. G (Hoodie)'),
                    _avatarSelectionItem(1, 'Miss Leaf'),
                    _avatarSelectionItem(2, 'Eco Sprout'),
                    _avatarSelectionItem(3, 'Solar Buddy'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (_avatarIndex == 0) ...[
                const Text('เลือกสีเสื้อฮู้ด (Mr. G)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _colorOption(const Color(0xFF2E7D32)),
                    _colorOption(const Color(0xFF1565C0)),
                    _colorOption(const Color(0xFFC62828)),
                    _colorOption(const Color(0xFFF57C00)),
                  ],
                ),
              ],
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _avatarSelectionItem(int index, String title) {
    final isSelected = _avatarIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _avatarIndex = index;
        });
        Navigator.pop(context);
      },
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        width: 80,
        child: Column(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: isSelected ? const Color(0xFF2E7D32) : Colors.transparent, width: 3),
              ),
              child: ClipOval(
                child: CustomPaint(
                  painter: _getAvatarPainterForIndex(index),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(title, style: TextStyle(fontSize: 11, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal), overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  CustomPainter _getAvatarPainterForIndex(int index) {
    switch (index) {
      case 0:
        return BoyAvatarPainter(hoodieColor: _hoodieColor, hairColor: _hairColor);
      case 1:
        return GirlAvatarPainter();
      case 2:
        return SproutAvatarPainter();
      case 3:
      default:
        return SolarAvatarPainter();
    }
  }

  Widget _colorOption(Color color) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _hoodieColor = color;
        });
        Navigator.pop(context);
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: _hoodieColor == color ? Colors.black : Colors.transparent,
            width: 2.5,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // List of tab contents
    final List<Widget> tabs = [
      // 0. Home Tab
      HomeTab(
        xp: _xp,
        level: _level,
        streakDays: _streakDays,
        onMascotTap: () {
          _addXP(15, 'ทำภารกิจรายวันสำเร็จ: ประหยัดพลังงาน', 'GreenPoint App', Icons.bolt, Colors.orange, const Color(0xFFFFF3E0));
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('คุณได้รับโบนัสภารกิจรายวัน +15 XP!')),
          );
        },
      ),
      // 1. Partner Store Tab
      PartnerStoreTab(
        xp: _xp,
        onRedeem: (cost, title, store) {
          if (_xp >= cost) {
            _addXP(-cost, title, store, Icons.card_giftcard, Colors.red, const Color(0xFFFFEBEE));
            return true;
          }
          return false;
        },
      ),
      // 2. Scan Tab
      ScanTab(
        onScanSuccess: (xpReward, title, merchant) {
          _addXP(xpReward, title, merchant, Icons.qr_code_scanner, const Color(0xFF2E7D32), const Color(0xFFE8F5E9));
          setState(() {
            _streakDays += 1;
          });
        },
      ),
      // 3. Profile Tab (Main view matching screen description)
      ProfileTab(
        xp: _xp,
        level: _level,
        streakDays: _streakDays,
        username: _username,
        avatarIndex: _avatarIndex,
        getAvatarPainter: _getAvatarPainterForIndex,
        notificationsCount: _notificationsCount,
        history: _history,
        achievements: _achievements,
        onChangeAvatar: _changeAvatarOptions,
        onChangeName: _changeNameDialog,
        onBellClick: () {
          setState(() {
            _notificationsCount = 0;
          });
          _showNotificationsDialog();
        },
        onViewAllAchievements: _showAllAchievementsPage,
        onViewAllTransactions: _showAllTransactionsPage,
      ),
    ];

    return MaterialApp(
      title: 'GreenPoint',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
        ),
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      home: Scaffold(
        backgroundColor: const Color(0xFFF9FBF9),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(child: tabs[_currentIndex]),
              CustomBottomNavBar(
                currentIndex: _currentIndex,
                onTap: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showNotificationsDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'การแจ้งเตือน (Notifications)',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.notifications_active, color: Color(0xFF2E7D32)),
                ],
              ),
              const SizedBox(height: 16),
              _notificationItem('ยินดีด้วย! คุณสะสมการใช้งานครบ 12 วันแล้ว'),
              const Divider(),
              _notificationItem('มีโปรโมชันแลกรับแก้วน้ำลดสภาวะโลกร้อนที่ร้าน Cha-ji Coffee'),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _notificationItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.circle, size: 8, color: Color(0xFF2E7D32)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  void _showAllAchievementsPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: const Text('Achievements ทั้งหมด'),
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _achievements.length,
            itemBuilder: (context, index) {
              final item = _achievements[index];
              return Card(
                elevation: 1.5,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: item['unlocked'] ? item['color'].withOpacity(0.12) : Colors.grey.shade100,
                    child: Icon(item['icon'], color: item['unlocked'] ? item['color'] : Colors.grey),
                  ),
                  title: Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(item['description']),
                  trailing: Icon(
                    item['unlocked'] ? Icons.check_circle : Icons.lock,
                    color: item['unlocked'] ? const Color(0xFF2E7D32) : Colors.grey,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _showAllTransactionsPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: const Text('ประวัติรายการทั้งหมด'),
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
          ),
          body: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: _history.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = _history[index];
              final bool isPositive = item['xp'] > 0;
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: item['bgColor'],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(item['icon'], color: item['iconColor'], size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(item['subtitle'], style: const TextStyle(fontSize: 11, color: Colors.black38)),
                        ],
                      ),
                    ),
                    Text(
                      '${isPositive ? '+' : ''}${item['xp']} XP',
                      style: TextStyle(fontWeight: FontWeight.bold, color: isPositive ? const Color(0xFF2E7D32) : Colors.red),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ==================== TABS & SUB-SCREENS ====================

// 0. Home Tab
class HomeTab extends StatelessWidget {
  final int xp;
  final int level;
  final int streakDays;
  final VoidCallback onMascotTap;

  const HomeTab({
    super.key,
    required this.xp,
    required this.level,
    required this.streakDays,
    required this.onMascotTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'หน้าหลัก GreenPoint 🌿',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32)),
          ),
          const SizedBox(height: 10),
          const Text(
            'ยินดีต้อนรับเข้าสู่แอปเพื่อสิ่งแวดล้อม มาร่วมลดคาร์บอนฟุตพริ้นท์ไปด้วยกัน!',
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 24),
          
          // Mascot card acting as a mini game/interactive element
          GestureDetector(
            onTap: onMascotTap,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFE8F5E9), Color(0xFFC8E6C9)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 60,
                    height: 60,
                    child: CustomPaint(painter: MascotBottlePainter()),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'แตะเพื่อรับแต้มกิจกรรมรายวัน!',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32), fontSize: 14),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'ช่วยสิ่งแวดล้อมวันนี้เพื่อโลกวันพรุ่งนี้ที่ดีขึ้น',
                          style: TextStyle(fontSize: 11, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF2E7D32)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Informative card
          const Text(
            'ไอเดียรักษ์โลกแนะนำวันนี้',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView(
              children: [
                _tipCard('ใช้บันไดแทนลิฟต์', 'ช่วยประหยัดพลังงานไฟฟ้าและได้ออกกำลังกายในเวลาเดียวกัน', Icons.stairs),
                _tipCard('พกขวดน้ำส่วนตัว', 'ลดขยะขวดพลาสติกแบบใช้ครั้งเดียวทิ้งได้มากกว่า 300 ขวดต่อปี', Icons.local_drink),
                _tipCard('ถอดปลั๊กเมื่อไม่ใช้งาน', 'ปิดสวิตช์และถอดปลั๊กอุปกรณ์ไฟฟ้าย่อย เพื่อลดกระแสไฟแฝง', Icons.power),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tipCard(String title, String desc, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF2E7D32), size: 28),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc, style: const TextStyle(fontSize: 12)),
      ),
    );
  }
}

// 1. Partner Store Tab (With Visuals Matching Items)
class PartnerStoreTab extends StatelessWidget {
  final int xp;
  final bool Function(int cost, String title, String store) onRedeem;

  const PartnerStoreTab({
    super.key,
    required this.xp,
    required this.onRedeem,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        'title': 'กระบอกน้ำตราหมีสุดชิค',
        'cost': 50,
        'store': 'GreenPoint Shop',
        'painter': BearBottlePainter(),
      },
      {
        'title': 'ถุงผ้าดิบลายรักษ์โลก',
        'cost': 30,
        'store': 'GreenPoint Shop',
        'painter': EcoBagPainter(),
      },
      {
        'title': 'ส่วนลดกาแฟ 15 บาท',
        'cost': 15,
        'store': 'Cha-ji Coffee',
        'painter': CoffeeDiscountPainter(),
      },
      {
        'title': 'ลูกชิ้นปิ้งแถมฟรี 1 ไม้',
        'cost': 10,
        'store': 'ร้านลูกชิ้นอ้วน',
        'painter': MeatballPainter(),
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Green Store 🛒',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(12)),
                child: Text('แต้มของคุณ: $xp XP', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Dynamic Image matching item name drawn via CustomPainter
                        Container(
                          height: 90,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F8F5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: CustomPaint(
                              painter: item['painter'] as CustomPainter,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                        Text(item['store'], style: const TextStyle(fontSize: 10, color: Colors.black45)),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${item['cost']} XP', style: const TextStyle(fontWeight: FontWeight.w700, color: Colors.redAccent, fontSize: 13)),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2E7D32),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                textStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                              ),
                              onPressed: () {
                                final success = onRedeem(item['cost'], item['title'], item['store']);
                                if (success) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('แลกรับ "${item['title']}" สำเร็จแล้ว!')),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('ขออภัย แต้มสะสม XP ของคุณไม่เพียงพอ')),
                                  );
                                }
                              },
                              child: const Text('แลกเลย'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// 2. Scan Tab (Mock QR scanner animation)
class ScanTab extends StatefulWidget {
  final void Function(int xp, String title, String merchant) onScanSuccess;

  const ScanTab({
    super.key,
    required this.onScanSuccess,
  });

  @override
  State<ScanTab> createState() => _ScanTabState();
}

class _ScanTabState extends State<ScanTab> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const Text('Scan QR Code 📸', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
          const SizedBox(height: 8),
          const Text('สแกน QR Code ที่ร้านค้าพันธมิตรเพื่อรับคะแนน XP สะสม', style: TextStyle(fontSize: 13, color: Colors.black54)),
          const Spacer(),
          
          Center(
            child: Stack(
              children: [
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFF2E7D32), width: 3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    child: Icon(Icons.qr_code, size: 100, color: Colors.grey),
                  ),
                ),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Positioned(
                      top: 10 + (_controller.value * 230),
                      left: 10,
                      right: 10,
                      child: Container(
                        height: 3,
                        decoration: const BoxDecoration(
                          color: Colors.greenAccent,
                          boxShadow: [
                            BoxShadow(color: Colors.greenAccent, blurRadius: 8, spreadRadius: 1),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          
          const Spacer(),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.qr_code_scanner),
            label: const Text('จำลองการสแกน QR Code', style: TextStyle(fontWeight: FontWeight.bold)),
            onPressed: () {
              widget.onScanSuccess(10, 'สแกน QR code ที่ร้านกระเจี๊ยบ', 'Cha-ji Coffee');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('จำลองสแกนสำเร็จ! ได้รับ +10 XP')),
              );
            },
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

// 3. Profile Tab (Main View)
class ProfileTab extends StatelessWidget {
  final int xp;
  final int level;
  final int streakDays;
  final String username;
  final int avatarIndex;
  final CustomPainter Function(int index) getAvatarPainter;
  final int notificationsCount;
  final List<Map<String, dynamic>> history;
  final List<Map<String, dynamic>> achievements;
  final VoidCallback onChangeAvatar;
  final VoidCallback onChangeName;
  final VoidCallback onBellClick;
  final VoidCallback onViewAllAchievements;
  final VoidCallback onViewAllTransactions;

  const ProfileTab({
    super.key,
    required this.xp,
    required this.level,
    required this.streakDays,
    required this.username,
    required this.avatarIndex,
    required this.getAvatarPainter,
    required this.notificationsCount,
    required this.history,
    required this.achievements,
    required this.onChangeAvatar,
    required this.onChangeName,
    required this.onBellClick,
    required this.onViewAllAchievements,
    required this.onViewAllTransactions,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // App Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(color: Color(0xFFE8F5E9), shape: BoxShape.circle),
                    child: const Icon(Icons.eco, color: Color(0xFF2E7D32), size: 24),
                  ),
                  const SizedBox(width: 8),
                  const Text('GreenPoint', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
                ],
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_none_outlined, color: Colors.black87, size: 28),
                    onPressed: onBellClick,
                  ),
                  if (notificationsCount > 0)
                    Positioned(
                      right: 10,
                      top: 10,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),

        // Scrollable Screen Area
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                children: [
                  // Profile Card
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFE8F5E9), width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF2E7D32).withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 84,
                                  height: 84,
                                  decoration: const BoxDecoration(color: Color(0xFFA5D6A7), shape: BoxShape.circle),
                                  child: ClipOval(
                                    child: CustomPaint(
                                      painter: getAvatarPainter(avatarIndex),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: GestureDetector(
                                    onTap: onChangeAvatar,
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 4, offset: const Offset(0, 2)),
                                        ],
                                      ),
                                      child: const Icon(Icons.camera_alt_outlined, size: 16, color: Colors.black87),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      // Clickable Username to edit name
                                      GestureDetector(
                                        onTap: onChangeName,
                                        child: Row(
                                          children: [
                                            Text(username, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
                                            const SizedBox(width: 4),
                                            const Icon(Icons.edit, size: 16, color: Colors.grey),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(12)),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.eco, color: Color(0xFF2E7D32), size: 12),
                                            const SizedBox(width: 2),
                                            Text('Level $level', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  const Text('รักษ์โลกในแบบของเรา 🍃', style: TextStyle(fontSize: 14, color: Colors.black54)),
                                  const SizedBox(height: 8),
                                  Row(
                                    textBaseline: TextBaseline.alphabetic,
                                    crossAxisAlignment: CrossAxisAlignment.baseline,
                                    children: [
                                      Text('$xp XP', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
                                      const Text(' / 500 XP', style: TextStyle(fontSize: 12, color: Colors.black38)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: xp / 500,
                            minHeight: 8,
                            backgroundColor: const Color(0xFFE0E0E0),
                            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF2E7D32)),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text('อีก ${500 - xp} XP เพื่อเลื่อนเป็น Level ${level + 1}', style: const TextStyle(fontSize: 12, color: Colors.black45)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Mascot Card
                  Container(
                    height: 104,
                    padding: const EdgeInsets.symmetric(horizontal: 14.0),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFFE8F5E9), Color(0xFFF1F8F5)]),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: 0,
                          bottom: 0,
                          top: 0,
                          child: Icon(Icons.eco_outlined, size: 76, color: const Color(0xFF2E7D32).withOpacity(0.12)),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 60,
                              height: 76,
                              margin: const EdgeInsets.only(right: 12),
                              child: CustomPaint(painter: MascotBottlePainter()),
                            ),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
                                ),
                                child: const Text(
                                  'ยอดเยี่ยมมาก! คุณกำลังช่วยโลกไปพร้อมกับสร้างสิ่งดีๆ ให้ตัวเอง',
                                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF2E7D32), height: 1.4),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Streak Card
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 4))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: const BoxDecoration(color: Color(0xFFE8F5E9), shape: BoxShape.circle),
                              child: const Icon(Icons.local_fire_department, color: Color(0xFF2E7D32), size: 26),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('ใช้แอปต่อเนื่อง', style: TextStyle(fontSize: 13, color: Colors.black54, fontWeight: FontWeight.w500)),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Text('$streakDays', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
                                    const SizedBox(width: 4),
                                    const Text('วัน', style: TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w600)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(7, (index) {
                            final List<String> days = ['จ.', 'อ.', 'พ.', 'พฤ.', 'ศ.', 'ส.', 'อา.'];
                            final completed = index < 6;
                            return Column(
                              children: [
                                completed
                                    ? Container(
                                        width: 24,
                                        height: 24,
                                        decoration: const BoxDecoration(color: Color(0xFF2E7D32), shape: BoxShape.circle),
                                        child: const Icon(Icons.check, color: Colors.white, size: 14),
                                      )
                                    : Container(
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300, width: 2)),
                                      ),
                                const SizedBox(height: 6),
                                Text(days[index], style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: completed ? Colors.black87 : Colors.black38)),
                              ],
                            );
                          }),
                        ),
                        const Divider(height: 24, color: Color(0xFFF1F8F5)),
                        const Text('เก่งมาก! รักษ์โลกอย่างต่อเนื่อง', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Colors.black87)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Achievements Section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Achievements', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                          GestureDetector(
                            onTap: onViewAllAchievements,
                            child: const Row(
                              children: [
                                Text('ดูทั้งหมด', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF2E7D32))),
                                Icon(Icons.chevron_right, size: 16, color: Color(0xFF2E7D32)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 96,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          itemCount: achievements.length,
                          itemBuilder: (context, index) {
                            final item = achievements[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 16.0),
                              child: Column(
                                children: [
                                  Container(
                                    width: 58,
                                    height: 58,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: item['unlocked'] ? item['color'].withOpacity(0.12) : Colors.grey.shade100,
                                      border: Border.all(color: item['unlocked'] ? item['color'] : Colors.grey.shade300, width: 2.5),
                                    ),
                                    child: Center(
                                      child: Icon(item['icon'], color: item['unlocked'] ? item['color'] : Colors.grey.shade400, size: 26),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(item['name'], style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: item['unlocked'] ? Colors.black87 : Colors.black38)),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Transactions Section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('ประวัติการทำรายการ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                          GestureDetector(
                            onTap: onViewAllTransactions,
                            child: const Row(
                              children: [
                                Text('ดูทั้งหมด', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF2E7D32))),
                                Icon(Icons.chevron_right, size: 16, color: Color(0xFF2E7D32)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: history.length > 4 ? 4 : history.length,
                        separatorBuilder: (context, index) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final item = history[index];
                          final bool isPositive = item['xp'] > 0;
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 4, offset: const Offset(0, 2))],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(color: item['bgColor'], borderRadius: BorderRadius.circular(12)),
                                  child: Icon(item['icon'], color: item['iconColor'], size: 20),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(item['title'], style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: Colors.black87), maxLines: 1, overflow: TextOverflow.ellipsis),
                                      const SizedBox(height: 4),
                                      Text(item['subtitle'], style: const TextStyle(fontSize: 11, color: Colors.black38), maxLines: 1, overflow: TextOverflow.ellipsis),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${isPositive ? '+' : ''}${item['xp']} XP',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isPositive ? const Color(0xFF2E7D32) : Colors.red),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.chevron_right, size: 18, color: Colors.black26),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ==================== CUSTOM PAINTERS FOR PRESET AVATARS ====================

// 0. Mr. G (Boy Hoodie)
class BoyAvatarPainter extends CustomPainter {
  final Color hoodieColor;
  final Color hairColor;

  BoyAvatarPainter({
    required this.hoodieColor,
    required this.hairColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // 1. Hoodie (Body)
    paint.color = hoodieColor;
    final pathHoodie = Path();
    pathHoodie.moveTo(center.dx - radius * 0.8, size.height);
    pathHoodie.quadraticBezierTo(center.dx - radius * 0.7, size.height - radius * 0.7, center.dx, size.height - radius * 0.7);
    pathHoodie.quadraticBezierTo(center.dx + radius * 0.7, size.height - radius * 0.7, center.dx + radius * 0.8, size.height);
    pathHoodie.lineTo(center.dx - radius * 0.8, size.height);
    canvas.drawPath(pathHoodie, paint);

    // 2. Neck
    paint.color = const Color(0xFFFFCC80);
    canvas.drawRect(Rect.fromCenter(center: Offset(center.dx, center.dy + radius * 0.25), width: radius * 0.35, height: radius * 0.3), paint);

    // 3. Face
    canvas.drawCircle(Offset(center.dx, center.dy - radius * 0.1), radius * 0.45, paint);

    // 4. Hair
    paint.color = hairColor;
    final pathHair = Path();
    pathHair.addArc(Rect.fromCircle(center: Offset(center.dx, center.dy - radius * 0.18), radius: radius * 0.46), 3.14, 3.14);
    canvas.drawPath(pathHair, paint);

    final pathBangs = Path();
    pathBangs.moveTo(center.dx - radius * 0.4, center.dy - radius * 0.18);
    pathBangs.lineTo(center.dx - radius * 0.2, center.dy - radius * 0.1);
    pathBangs.lineTo(center.dx, center.dy - radius * 0.25);
    pathBangs.lineTo(center.dx + radius * 0.2, center.dy - radius * 0.1);
    pathBangs.lineTo(center.dx + radius * 0.4, center.dy - radius * 0.18);
    pathBangs.close();
    canvas.drawPath(pathBangs, paint);

    // 5. Eyes
    paint.color = const Color(0xFF212121);
    canvas.drawCircle(Offset(center.dx - radius * 0.15, center.dy - radius * 0.05), 3.5, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.15, center.dy - radius * 0.05), 3.5, paint);

    // 6. Smile
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 2.0;
    paint.color = const Color(0xFFD84315);
    canvas.drawArc(Rect.fromCenter(center: Offset(center.dx, center.dy + radius * 0.08), width: radius * 0.18, height: radius * 0.1), 0, 3.14, false, paint);

    // Blush
    paint.style = PaintingStyle.fill;
    paint.color = Colors.red.withOpacity(0.3);
    canvas.drawCircle(Offset(center.dx - radius * 0.24, center.dy + radius * 0.05), 4, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.24, center.dy + radius * 0.05), 4, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// 1. Miss Leaf (Girl with green hair ribbon)
class GirlAvatarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Background color
    paint.color = const Color(0xFFE8F5E9);
    canvas.drawCircle(center, radius, paint);

    // Green shirt
    paint.color = const Color(0xFF81C784);
    final pathShirt = Path();
    pathShirt.moveTo(center.dx - radius * 0.8, size.height);
    pathShirt.quadraticBezierTo(center.dx, size.height - radius * 0.5, center.dx + radius * 0.8, size.height);
    pathShirt.close();
    canvas.drawPath(pathShirt, paint);

    // Neck
    paint.color = const Color(0xFFFFD54F); // skin color
    canvas.drawRect(Rect.fromCenter(center: Offset(center.dx, center.dy + radius * 0.3), width: radius * 0.3, height: radius * 0.2), paint);

    // Face
    canvas.drawCircle(Offset(center.dx, center.dy), radius * 0.44, paint);

    // Hair - Long Hair / Ponytail
    paint.color = const Color(0xFF8D6E63); // Brown hair
    canvas.drawCircle(Offset(center.dx - radius * 0.4, center.dy + radius * 0.2), radius * 0.18, paint); // left ponytail
    canvas.drawCircle(Offset(center.dx + radius * 0.4, center.dy + radius * 0.2), radius * 0.18, paint); // right ponytail
    
    // Top Hair cap
    final pathHairCap = Path();
    pathHairCap.addArc(Rect.fromCircle(center: Offset(center.dx, center.dy - radius * 0.1), radius: radius * 0.45), 3.14, 3.14);
    canvas.drawPath(pathHairCap, paint);

    // Hair Ribbons
    paint.color = const Color(0xFF2E7D32);
    canvas.drawCircle(Offset(center.dx - radius * 0.38, center.dy + radius * 0.05), 6, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.38, center.dy + radius * 0.05), 6, paint);

    // Eyes
    paint.color = Colors.black87;
    canvas.drawCircle(Offset(center.dx - radius * 0.15, center.dy), 3, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.15, center.dy), 3, paint);

    // Blushing
    paint.color = Colors.pinkAccent.withOpacity(0.4);
    canvas.drawCircle(Offset(center.dx - radius * 0.24, center.dy + radius * 0.1), 4, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.24, center.dy + radius * 0.1), 4, paint);

    // Smile
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 1.8;
    paint.color = Colors.redAccent;
    canvas.drawArc(Rect.fromCenter(center: Offset(center.dx, center.dy + radius * 0.15), width: radius * 0.15, height: radius * 0.08), 0, 3.14, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 2. Eco Sprout (Plant seedling avatar)
class SproutAvatarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Background color
    paint.color = const Color(0xFFE0F2F1);
    canvas.drawCircle(center, radius, paint);

    // Pot / Base
    paint.color = const Color(0xFF8D6E63);
    final potPath = Path();
    potPath.moveTo(center.dx - radius * 0.4, size.height);
    potPath.lineTo(center.dx - radius * 0.3, center.dy + radius * 0.3);
    potPath.lineTo(center.dx + radius * 0.3, center.dy + radius * 0.3);
    potPath.lineTo(center.dx + radius * 0.4, size.height);
    potPath.close();
    canvas.drawPath(potPath, paint);

    // Stem
    paint.color = const Color(0xFF2E7D32);
    canvas.drawRect(Rect.fromCenter(center: Offset(center.dx, center.dy + radius * 0.1), width: 8, height: radius * 0.4), paint);

    // Left Leaf
    final leftLeaf = Path();
    leftLeaf.moveTo(center.dx, center.dy);
    leftLeaf.quadraticBezierTo(center.dx - radius * 0.4, center.dy - radius * 0.2, center.dx - radius * 0.4, center.dy);
    leftLeaf.quadraticBezierTo(center.dx - radius * 0.2, center.dy + radius * 0.1, center.dx, center.dy);
    canvas.drawPath(leftLeaf, paint);

    // Right Leaf
    final rightLeaf = Path();
    rightLeaf.moveTo(center.dx, center.dy - radius * 0.1);
    rightLeaf.quadraticBezierTo(center.dx + radius * 0.4, center.dy - radius * 0.3, center.dx + radius * 0.4, center.dy - radius * 0.1);
    rightLeaf.quadraticBezierTo(center.dx + radius * 0.2, center.dy, center.dx, center.dy - radius * 0.1);
    canvas.drawPath(rightLeaf, paint);

    // Cute face on the Pot
    paint.color = Colors.white;
    canvas.drawCircle(Offset(center.dx - radius * 0.15, center.dy + radius * 0.6), 3, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.15, center.dy + radius * 0.6), 3, paint);
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx - 1 - radius * 0.15, center.dy + radius * 0.6), 1.5, paint);
    canvas.drawCircle(Offset(center.dx - 1 + radius * 0.15, center.dy + radius * 0.6), 1.5, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 3. Solar Buddy (Sun character with sunglasses)
class SolarAvatarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Background color
    paint.color = const Color(0xFFFFFDE7);
    canvas.drawCircle(center, radius, paint);

    // Sun rays
    paint.color = const Color(0xFFFFB300);
    for (int i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(i * 3.14 / 4);
      final ray = Path();
      ray.moveTo(-6, -radius * 0.7);
      ray.lineTo(0, -radius * 0.95);
      ray.lineTo(6, -radius * 0.7);
      ray.close();
      canvas.drawPath(ray, paint);
      canvas.restore();
    }

    // Sun body
    paint.color = const Color(0xFFFDD835);
    canvas.drawCircle(center, radius * 0.55, paint);

    // Sunglasses (Cool look!)
    paint.color = const Color(0xFF212121);
    final glassesLeft = RRect.fromRectAndRadius(Rect.fromLTWH(center.dx - radius * 0.35, center.dy - radius * 0.18, radius * 0.3, radius * 0.22), const Radius.circular(8));
    final glassesRight = RRect.fromRectAndRadius(Rect.fromLTWH(center.dx + radius * 0.05, center.dy - radius * 0.18, radius * 0.3, radius * 0.22), const Radius.circular(8));
    canvas.drawRRect(glassesLeft, paint);
    canvas.drawRRect(glassesRight, paint);
    
    // Glasses bridge
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3.0;
    canvas.drawLine(Offset(center.dx - 4, center.dy - 8), Offset(center.dx + 4, center.dy - 8), paint);

    // Smile
    paint.color = const Color(0xFFE65100);
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 2.0;
    canvas.drawArc(Rect.fromCenter(center: Offset(center.dx, center.dy + radius * 0.12), width: radius * 0.2, height: radius * 0.1), 0, 3.14, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ==================== PARTNER STORE ITEM VISUAL PAINTERS ====================

// 1. Bear Thermos / Bottle (กระบอกน้ำตราหมีสุดชิค)
class BearBottlePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF8D6E63)
      ..strokeWidth = 2.0;

    // Draw background grid/circle decoration
    paint.color = const Color(0xFFE8F5E9);
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.height * 0.42, paint);

    final center = Offset(size.width / 2, size.height / 2);

    // Bear ears
    paint.color = const Color(0xFFBCAAA4);
    canvas.drawCircle(Offset(center.dx - 18, center.dy - 26), 10, paint);
    canvas.drawCircle(Offset(center.dx - 18, center.dy - 26), 10, strokePaint);
    canvas.drawCircle(Offset(center.dx + 18, center.dy - 26), 10, paint);
    canvas.drawCircle(Offset(center.dx + 18, center.dy - 26), 10, strokePaint);
    
    paint.color = const Color(0xFFD7CCC8);
    canvas.drawCircle(Offset(center.dx - 18, center.dy - 26), 5, paint);
    canvas.drawCircle(Offset(center.dx + 18, center.dy - 26), 5, paint);

    // Thermos Body
    paint.color = const Color(0xFFD7CCC8);
    final rectBody = Rect.fromLTWH(center.dx - 22, center.dy - 16, 44, 48);
    final rrectBody = RRect.fromRectAndRadius(rectBody, const Radius.circular(10));
    canvas.drawRRect(rrectBody, paint);
    canvas.drawRRect(rrectBody, strokePaint);

    // Cap/Rim
    paint.color = const Color(0xFF8D6E63);
    final rectCap = Rect.fromLTWH(center.dx - 16, center.dy - 24, 32, 8);
    final rrectCap = RRect.fromRectAndRadius(rectCap, const Radius.circular(3));
    canvas.drawRRect(rrectCap, paint);
    canvas.drawRRect(rrectCap, strokePaint);

    // Bear face details on thermos
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx - 8, center.dy), 2, paint);
    canvas.drawCircle(Offset(center.dx + 8, center.dy), 2, paint);
    
    // Snout
    paint.color = Colors.white;
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx, center.dy + 6), width: 10, height: 7), paint);
    paint.color = Colors.black;
    canvas.drawCircle(Offset(center.dx, center.dy + 5), 1.5, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 2. Eco Tote Bag (ถุงผ้าดิบลายรักษ์โลก)
class EcoBagPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF2E7D32)
      ..strokeWidth = 2.0;

    // Backdrop circle
    paint.color = const Color(0xFFE8F5E9);
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.height * 0.42, paint);

    final center = Offset(size.width / 2, size.height / 2);

    // Handles
    paint.color = Colors.transparent;
    canvas.drawArc(Rect.fromLTWH(center.dx - 16, center.dy - 32, 14, 22), 3.14, 3.14, false, strokePaint);
    canvas.drawArc(Rect.fromLTWH(center.dx + 2, center.dy - 32, 14, 22), 3.14, 3.14, false, strokePaint);

    // Tote body
    paint.color = const Color(0xFFFFF9C4); // Cream canvas color
    final rectBody = Rect.fromLTWH(center.dx - 24, center.dy - 16, 48, 44);
    final rrectBody = RRect.fromRectAndRadius(rectBody, const Radius.circular(4));
    canvas.drawRRect(rrectBody, paint);
    
    final bagOutlinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF795548)
      ..strokeWidth = 1.8;
    canvas.drawRRect(rrectBody, bagOutlinePaint);

    // Green Leaf branding on Bag
    paint.color = const Color(0xFF2E7D32);
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx, center.dy + 4), width: 14, height: 20), paint);
    paint.color = Colors.white;
    canvas.drawOval(Rect.fromCenter(center: Offset(center.dx + 4, center.dy + 2), width: 8, height: 12), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 3. Coffee Discount (ส่วนลดกาแฟ 15 บาท)
class CoffeeDiscountPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF4E342E)
      ..strokeWidth = 2.0;

    // Backdrop circle
    paint.color = const Color(0xFFE8F5E9);
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.height * 0.42, paint);

    final center = Offset(size.width / 2, size.height / 2);

    // Coffee cup base
    paint.color = const Color(0xFF8D6E63);
    final cupPath = Path();
    cupPath.moveTo(center.dx - 18, center.dy - 12);
    cupPath.lineTo(center.dx - 14, center.dy + 22);
    cupPath.lineTo(center.dx + 14, center.dy + 22);
    cupPath.lineTo(center.dx + 18, center.dy - 12);
    cupPath.close();
    canvas.drawPath(cupPath, paint);
    canvas.drawPath(cupPath, strokePaint);

    // Cup lid
    paint.color = const Color(0xFFD7CCC8);
    final rectLid = Rect.fromLTWH(center.dx - 21, center.dy - 20, 42, 8);
    final rrectLid = RRect.fromRectAndRadius(rectLid, const Radius.circular(3));
    canvas.drawRRect(rrectLid, paint);
    canvas.drawRRect(rrectLid, strokePaint);

    // Cup Sleeve/Label with discount text
    paint.color = const Color(0xFFC8E6C9);
    final rectSleeve = Rect.fromLTWH(center.dx - 16, center.dy - 4, 32, 16);
    canvas.drawRect(rectSleeve, paint);

    // Eco icon (leaf) on Sleeve
    paint.color = const Color(0xFF2E7D32);
    canvas.drawCircle(Offset(center.dx, center.dy + 4), 5, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 4. Meatballs Skewer (ลูกชิ้นปิ้งแถมฟรี 1 ไม้)
class MeatballPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF795548)
      ..strokeWidth = 2.0;

    // Backdrop circle
    paint.color = const Color(0xFFE8F5E9);
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.height * 0.42, paint);

    final center = Offset(size.width / 2, size.height / 2);

    // Bamboo Stick
    paint.color = const Color(0xFFD7CCC8);
    canvas.drawRect(Rect.fromCenter(center: Offset(center.dx, center.dy + 4), width: 3, height: 60), paint);

    // Three Meatballs on stick
    paint.color = const Color(0xFFFFCC80); // meatball color
    canvas.drawCircle(Offset(center.dx, center.dy - 16), 12, paint);
    canvas.drawCircle(Offset(center.dx, center.dy - 16), 12, strokePaint);

    canvas.drawCircle(Offset(center.dx, center.dy + 4), 12, paint);
    canvas.drawCircle(Offset(center.dx, center.dy + 4), 12, strokePaint);

    canvas.drawCircle(Offset(center.dx, center.dy + 24), 12, paint);
    canvas.drawCircle(Offset(center.dx, center.dy + 24), 12, strokePaint);

    // Grill marks on meatballs (darker lines)
    paint.color = const Color(0xFF5D4037);
    canvas.drawLine(Offset(center.dx - 8, center.dy - 18), Offset(center.dx + 4, center.dy - 14), paint);
    canvas.drawLine(Offset(center.dx - 6, center.dy + 2), Offset(center.dx + 6, center.dy + 6), paint);
    canvas.drawLine(Offset(center.dx - 8, center.dy + 22), Offset(center.dx + 4, center.dy + 26), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom Painter for Mascot Recycling Bottle Character
class MascotBottlePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = const Color(0xFF2E7D32);

    // 1. Draw Bottle Body (Rounded container/bottle shape)
    paint.color = const Color(0xFFE8F5E9);
    final rectBody = Rect.fromLTWH(8, 16, size.width - 16, size.height - 24);
    final rrectBody = RRect.fromRectAndRadius(rectBody, const Radius.circular(16));
    canvas.drawRRect(rrectBody, paint);
    canvas.drawRRect(rrectBody, strokePaint);

    // 2. Bottle Cap (Top)
    paint.color = const Color(0xFF81C784);
    final rectCap = Rect.fromLTWH(size.width / 2 - 10, 8, 20, 8);
    final rrectCap = RRect.fromRectAndRadius(rectCap, const Radius.circular(3));
    canvas.drawRRect(rrectCap, paint);
    canvas.drawRRect(rrectCap, strokePaint);

    // 3. Cute face: Eyes (Little black dots)
    paint.color = Colors.black;
    canvas.drawCircle(Offset(size.width / 2 - 8, size.height / 2 - 4), 2.5, paint);
    canvas.drawCircle(Offset(size.width / 2 + 8, size.height / 2 - 4), 2.5, paint);

    // Blush cheeks
    paint.color = Colors.redAccent.withOpacity(0.5);
    canvas.drawCircle(Offset(size.width / 2 - 12, size.height / 2), 2.5, paint);
    canvas.drawCircle(Offset(size.width / 2 + 12, size.height / 2), 2.5, paint);

    // Smile
    final smilePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = Colors.black;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height / 2 - 2),
        width: 6,
        height: 4,
      ),
      0,
      3.14,
      false,
      smilePaint,
    );

    // 4. Recycle icon on belly
    paint.color = const Color(0xFF4CAF50);
    final iconCenter = Offset(size.width / 2, size.height / 2 + 14);
    
    // Draw simplified recycling triangle using path
    final pathRecycle = Path();
    pathRecycle.moveTo(iconCenter.dx, iconCenter.dy - 8);
    pathRecycle.lineTo(iconCenter.dx + 8, iconCenter.dy + 6);
    pathRecycle.lineTo(iconCenter.dx - 8, iconCenter.dy + 6);
    pathRecycle.close();
    
    final recycleOutlinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..color = const Color(0xFF2E7D32);
    canvas.drawPath(pathRecycle, recycleOutlinePaint);

    // Tiny leaf antenna on cap
    final leafPaint = Paint()..color = const Color(0xFF2E7D32);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2 + 4, 4),
        width: 6,
        height: 10,
      ),
      leafPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Bottom Navigation Bar
class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade100, width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_outlined, 'Home', 0),
                _buildNavItem(Icons.storefront_outlined, 'Partner Store', 1),
                _buildNavItem(Icons.qr_code_scanner_outlined, 'Scan', 2),
                _buildNavItem(Icons.person, 'Profile', 3),
              ],
            ),
          ),
          Container(
            width: 134,
            height: 5,
            margin: const EdgeInsets.only(bottom: 8, top: 4),
            decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(10)),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = currentIndex == index;
    final color = isSelected ? const Color(0xFF2E7D32) : Colors.black45;
    return InkWell(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 11, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: color),
          ),
        ],
      ),
    );
  }
}
