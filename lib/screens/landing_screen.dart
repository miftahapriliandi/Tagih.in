import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'register_screen.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class LandingScreen extends StatelessWidget {
  static const routeName = '/landing';

  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final pad = MediaQuery.of(context).padding;

    const double dw = 375;
    const double dh = 812;

    final double sx = size.width / dw;
    final double sy = (size.height - pad.top) / dh;

    final double redH = 500 * sy;
    final double scoopH = 24 * sy;
    final double scoopOverlap = -12 * sy;

    TextStyle poppins({
      required double fs,
      required FontWeight fw,
      required Color color,
      double? height,
    }) =>
        GoogleFonts.poppins(
          fontSize: fs * sx,
          fontWeight: fw,
          color: color,
          height: height,
        );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: true,
        top: false,
        child: SizedBox(
          width: size.width,
          height: size.height - pad.top,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // ================== AREA MERAH ==================
              Positioned(
                left: 0,
                top: 0,
                child: SizedBox(
                  width: size.width,
                  height: redH,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Background merah
                      Container(
                        width: size.width,
                        height: redH,
                        decoration: BoxDecoration(
                          color: const Color(0xFF8F3333),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(20 * sx),
                            bottomRight: Radius.circular(20 * sx),
                          ),
                        ),
                      ),


                      // Mockup di belakang scoop putih
                      Positioned(
                        left: 69 * sx,
                        top: 125 * sy,
                        child: Container(
                          width: 238 * sx,
                          height: 514 * sy,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20 * sx),
                            image: const DecorationImage(
                              image: AssetImage('assets/images/mockup.png'),
                              fit: BoxFit.cover,

                            ),
                          ),
                        ),
                      ),

                      // Judul
                      Positioned(
                        left: 154 * sx,
                        top: 78 * sy,
                        child: Text(
                          'Tagih.in',
                          style: poppins(
                            fs: 16,
                            fw: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

        

              // ================== TEKS UTAMA ==================
              Positioned(
                left: 22 * sx,
                top: 620 * sy,
                child: SizedBox(
                  width: 334 * sx,
                  child: Text(
                    'Sekarang nagih utang,\ngak perlu banyak drama',
                    textAlign: TextAlign.center,
                    style: poppins(
                      fs: 18,
                      fw: FontWeight.w600,
                      color: const Color(0xFF474A56),
                      height: 1.44,
                    ),
                  ),
                ),
              ),

              // ================== TOMBOL DAFTAR ==================
              Positioned(
                left: 20 * sx,
                top: 715 * sy,
                child: SizedBox(
                  width: 336 * sx,
                  height: 56 * sy,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8F3333),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12 * sx),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, RegisterScreen.routeName);
                    },
                    child: Text(
                      'Daftar',
                      style: poppins(
                        fs: 16,
                        fw: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),

              // ================== TOMBOL MASUK ==================
              Positioned(
                left: 20 * sx,
                top: 780 * sy,
                child: SizedBox(
                  width: 336 * sx,
                  height: 50 * sy,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, LoginScreen.routeName);
                    },
                    style: TextButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6 * sx),
                      ),
                    ),
                    child: Text(
                      'Masuk',
                      style: poppins(
                        fs: 16,
                        fw: FontWeight.w500,
                        color: const Color(0xFF8F3333),
                      ),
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
