import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Palette
  static const Color primary = Color(0xFF8F3333);
  static const Color primaryDark = Color(0xFFB64343);
  static const Color textDark = Color(0xFF474A56);
  static const Color grey8A = Color(0xFF8A8A8A);
  static const Color blueAmount = Color(0xFF334D8F);
  static const Color redAmount = Color(0xFFFF5959);
  static const Color barBg = Color(0xFFF0ECF6);

  int _tab = 0;

  // Mock data (ganti dengan data asli)
  final List<_HistoryEntry> _history = const [
    _HistoryEntry(
      emoji: '🍜',
      title: 'MAKAN MALAM',
      amountRight: 'Rp. 20,0000',
      subLeft: 'MAKAN DI 76',
      subRight: '09/10/21',
    ),
    _HistoryEntry(
      emoji: '☕',
      title: 'NGOPI SANTAI',
      amountRight: 'Rp. 15,000',
      subLeft: 'KOPI KENANGAN',
      subRight: '08/10/21',
    ),
    _HistoryEntry(
      emoji: '🎬',
      title: 'NONTON FILM',
      amountRight: 'Rp. 30,000',
      subLeft: 'CINEMA XXI',
      subRight: '07/10/21',
    ),
    _HistoryEntry(
      emoji: '🍔',
      title: 'BURGERAN',
      amountRight: 'Rp. 25,000',
      subLeft: 'BURGER KING',
      subRight: '06/10/21',
    ),
    // Tambah item untuk test mode scroll
    // _HistoryEntry(...),
  ];

  TextStyle _pp({
    required double size,
    required FontWeight weight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) =>
      GoogleFonts.poppins(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.of(context).padding;
    final bottomBarH = 68.0 + pad.bottom;
    final needsScroll = _history.length > 3; // threshold sederhana

    return Scaffold(
      backgroundColor: Colors.white,

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: primary,
        elevation: 4,
        onPressed: () {/* TODO */},
        child: const Icon(Icons.account_balance_wallet_rounded, color: Colors.white),
      ),

      bottomNavigationBar: BottomAppBar(
        color: barBg,
        elevation: 8,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SafeArea(
          top: false,
          bottom: true,
          child: SizedBox(
            height: 68,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(
                  icon: Icons.home_rounded,
                  label: 'Beranda',
                  active: _tab == 0,
                  onTap: () => setState(() => _tab = 0),
                ),
                _navItem(
                  icon: Icons.receipt_long_rounded,
                  label: 'Liat Hutang',
                  active: _tab == 1,
                  onTap: () => setState(() => _tab = 1),
                ),
                const SizedBox(width: 56), // ruang FAB
                _navItem(
                  icon: Icons.notifications_none_rounded,
                  label: 'Notifikasi',
                  active: _tab == 2,
                  onTap: () => setState(() => _tab = 2),
                ),
                _navItem(
                  icon: Icons.person_rounded,
                  label: 'Profil',
                  active: _tab == 3,
                  onTap: () => setState(() => _tab = 3),
                ),
              ],
            ),
          ),
        ),
      ),

      // Header & actions FIXED; hanya list history yang “adaptif” scroll
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== Header merah (fixed) =====
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(top: pad.top + 16, bottom: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profil & saldo
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage('assets/images/avatar.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Yandi', style: _pp(size: 16, weight: FontWeight.w500, color: Colors.white)),
                            const SizedBox(height: 6),
                            Text('Rp. 0', style: _pp(size: 22, weight: FontWeight.w700, color: Colors.white)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Sapaan
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text('Selamat datang, Yandi!', style: _pp(size: 22, weight: FontWeight.w600, color: Colors.white)),
                  ),
                  const SizedBox(height: 16),
                  // Kartu ringkasan
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [BoxShadow(color: Color(0x15000000), blurRadius: 16, offset: Offset(0, 6))],
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Yandi', style: _pp(size: 10, weight: FontWeight.w400, color: grey8A)),
                                    const SizedBox(height: 2),
                                    Text('SI PALING RAJIN BAYAR', style: _pp(size: 18, weight: FontWeight.w600, color: textDark)),
                                  ],
                                ),
                              ),
                              const Icon(Icons.bolt_rounded, color: Color(0xFFFFE082)),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('UDAH BAYAR', style: _pp(size: 10, weight: FontWeight.w400, color: grey8A)),
                                  const SizedBox(height: 6),
                                  Text('RP. 20,000', style: _pp(size: 22, weight: FontWeight.w700, color: blueAmount)),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('HUTANG', style: _pp(size: 10, weight: FontWeight.w400, color: grey8A)),
                                  const SizedBox(height: 6),
                                  Text('RP. 30,000', style: _pp(size: 22, weight: FontWeight.w700, color: redAmount)),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  // Quick actions
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text('Quick actions', style: _pp(size: 18, weight: FontWeight.w600, color: Colors.white)),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _QuickAction(
                          color: primaryDark,
                          icon: Icons.account_balance_wallet_outlined,
                          label: 'Bayar\nHutang',
                          onTap: () {/* TODO */},
                        ),
                        _QuickAction(
                          color: primaryDark,
                          icon: Icons.credit_card_rounded,
                          label: 'History\nBayar',
                          onTap: () {},
                        ),
                        _QuickAction(
                          color: primaryDark,
                          icon: Icons.bolt_rounded,
                          label: 'Lihat\nRanking',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== Title “Terakhir Bayar” (fixed) =====
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Terakhir Bayar', style: _pp(size: 20, weight: FontWeight.w600, color: textDark)),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero),
                  child: Text('SEMUA',
                    style: _pp(size: 12, weight: FontWeight.w500, color: textDark)
                        .copyWith(decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ),
          ),

          // ===== Hanya section ini yang adaptif =====
          Expanded(
            child: needsScroll
                ? ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + bottomBarH),
                    itemCount: _history.length,
                    itemBuilder: (ctx, i) => _HistoryCard(entry: _history[i]),
                  )
                : SingleChildScrollView(
                    // Tidak bisa di-scroll oleh user, tapi mencegah overflow.
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + bottomBarH),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: _history.map((e) => _HistoryCard(entry: e)).toList(),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    const inactive = Color(0xFFC8D1E1);
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: active ? textDark : inactive),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: active ? textDark : inactive,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.color,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          width: 112,
          height: 120,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: const Color(0xFFF8F8FA), size: 26),
                const SizedBox(height: 10),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFFF8F8FA),
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HistoryEntry {
  final String emoji;
  final String title;
  final String amountRight;
  final String subLeft;
  final String subRight;
  const _HistoryEntry({
    required this.emoji,
    required this.title,
    required this.amountRight,
    required this.subLeft,
    required this.subRight,
  });
}



class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.entry});
  final _HistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FA),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 6))],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 36,
            height: 36,
            child: Center(child: Text(entry.emoji, style: const TextStyle(fontSize: 24))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(entry.title,
                          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: _HomeScreenState.textDark)),
                    ),
                    Text(entry.amountRight,
                        style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: _HomeScreenState.textDark)),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: Text(entry.subLeft,
                          style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400, color: _HomeScreenState.grey8A)),
                    ),
                    Text(entry.subRight,
                        style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400, color: _HomeScreenState.grey8A)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
