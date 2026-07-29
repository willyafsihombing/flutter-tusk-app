import 'package:flutter/material.dart';

class SplashContent extends StatelessWidget {
  final String loadingText;

  const SplashContent({super.key, this.loadingText = 'Menyiapkan halaman...'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F3F5),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(top: 60, left: 20, child: _cloud(50)),
            Positioned(top: 180, right: 10, child: _cloud(40)),
            Positioned(top: 340, left: 10, child: _cloud(45)),
            Column(
              children: [
                const Spacer(flex: 2),
                SizedBox(
                  height: 220,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // badge checklist (kiri bawah)
                      Positioned(
                        left: 40,
                        bottom: 30,
                        child: _floatingBadge(
                          icon: Icons.checklist_rounded,
                          color: const Color(0xFF3B82F6),
                        ),
                      ),
                      // badge calendar (kanan atas)
                      Positioned(
                        right: 30,
                        top: 10,
                        child: _floatingBadge(
                          icon: Icons.calendar_today_rounded,
                          color: const Color(0xFFA855F7),
                        ),
                      ),
                      // badge notifikasi (kanan bawah)
                      Positioned(
                        right: 50,
                        bottom: 10,
                        child: _floatingBadge(
                          icon: Icons.notifications_rounded,
                          color: const Color(0xFF22C55E),
                        ),
                      ),
                      // logo utama di tengah
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1F2937),
                          borderRadius: BorderRadius.circular(26),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.task_alt_rounded,
                          color: Colors.white,
                          size: 48,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                const Text(
                  'Tusk',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Kelola Task. Kerja Lebih Cerdas.',
                  style: TextStyle(fontSize: 14, color: Colors.black45),
                ),

                const Spacer(flex: 3),
                _buildPedestal(),

                const SizedBox(height: 36),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.black45,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      loadingText,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black45,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _floatingBadge({required IconData icon, required Color color}) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.5),
            blurRadius: 18,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Icon(icon, color: Colors.white, size: 22),
    );
  }

  Widget _cloud(double size) {
    return Icon(Icons.cloud, size: size, color: Colors.white);
  }

  Widget _buildPedestal() {
    return SizedBox(
      width: 220,
      height: 70,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // dasar podium (lebar)
          Container(
            width: 220,
            height: 24,
            decoration: BoxDecoration(
              color: const Color(0xFFE5E7EB),
              borderRadius: BorderRadius.circular(100),
            ),
          ),
          // tengah podium
          Positioned(
            bottom: 14,
            child: Container(
              width: 170,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(100),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
            ),
          ),
          // atas podium
          Positioned(
            bottom: 34,
            child: Container(
              width: 110,
              height: 26,
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: const Color(0xFFECEDF0)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
