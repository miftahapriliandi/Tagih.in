import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

/// Matikan glow & overscroll effect
class _NoGlowBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameC = TextEditingController();
  final _pwdC = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _usernameC.dispose();
    _pwdC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final pad = MediaQuery.of(context).padding;

    // Figma base size
    const dw = 375.0;
    const dh = 812.0;

    // scale factors
    final sx = size.width / dw;
    final sy = (size.height - pad.top) / dh;

    // Colors
    const primary = Color(0xFF8F3333);
    const textDark = Color(0xFF474A56);
    const borderGrey = Color(0xFFC8D1E1);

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

    // Geometry from Figma
    final sheetTop = 182 * sy;
    final sheetHeight = (630 * sy).clamp(460.0, size.height);
    final titleTop = 60 * sy;

    final keyboardUp = MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      backgroundColor: primary,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // ========= Title on red header =========
            Positioned(
              left: 20 * sx,
              top: titleTop,
              right: 20 * sx,
              child: Text(
                'Masuk',
                textAlign: TextAlign.center,
                style: poppins(
                  fs: 20,
                  fw: FontWeight.w500,
                  color: Colors.white,
                  height: 1.44,
                ),
              ),
            ),

            // ========= White sheet =========
            Positioned(
              left: -1 * sx,
              right: 0,
              top: sheetTop,
              child: Container(
                height: sheetHeight,
                padding: EdgeInsets.only(
                  top: 20 * sy,
                  left: 20 * sx,
                  right: 20 * sx,
                  bottom: (50 * sy) + MediaQuery.of(context).padding.bottom,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15 * sx),
                    topRight: Radius.circular(15 * sx),
                  ),
                ),
                child: Form(
                  key: _formKey,
                  child: LayoutBuilder(
                    builder: (context, c) {
                      return ScrollConfiguration(
                        behavior: _NoGlowBehavior(),
                        child: SingleChildScrollView(
                          physics: keyboardUp
                              ? const ClampingScrollPhysics()
                              : const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.only(
                            bottom:
                                keyboardUp ? MediaQuery.of(context).viewInsets.bottom : 0,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // ===== Username =====
                              _label('Username', poppins),
                              SizedBox(height: 6 * sy),
                              _input(
                                controller: _usernameC,
                                hint: 'Masukin username ya',
                                poppins: poppins,
                                sx: sx,
                                sy: sy,
                                borderColor: borderGrey,
                                textColor: textDark,
                                validator: (v) => (v == null || v.trim().isEmpty)
                                    ? 'Wajib diisi'
                                    : null,
                              ),
                              SizedBox(height: 24 * sy),

                              // ===== Password =====
                              _label('Password', poppins),
                              SizedBox(height: 6 * sy),
                              _input(
                                controller: _pwdC,
                                hint: 'Masukin password',
                                obscure: _obscure,
                                poppins: poppins,
                                sx: sx,
                                sy: sy,
                                borderColor: borderGrey,
                                textColor: textDark,
                                suffix: IconButton(
                                  splashRadius: 20 * sx,
                                  onPressed: () =>
                                      setState(() => _obscure = !_obscure),
                                  icon: Icon(
                                    _obscure
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    size: 20 * sx,
                                    color: textDark,
                                  ),
                                ),
                                validator: (v) => (v == null || v.isEmpty)
                                    ? 'Wajib diisi'
                                    : null,
                              ),

                              // ===== Forgot password =====
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  style: TextButton.styleFrom(
                                    foregroundColor: textDark,
                                    padding: EdgeInsets.zero,
                                  ),
                                  onPressed: () {
                                    // TODO: route ke halaman lupa password
                                  },
                                  child: Text(
                                    'Lupa password?',
                                    style: poppins(
                                      fs: 14,
                                      fw: FontWeight.w500,
                                      color: textDark,
                                    ).copyWith(decoration: TextDecoration.underline),
                                  ),
                                ),
                              ),

                              SizedBox(height: 16 * sy),

                              // ===== Belum punya akun? Daftar =====
                              Center(
                                child: RichText(
                                  text: TextSpan(
                                    style: poppins(
                                      fs: 16,
                                      fw: FontWeight.w400,
                                      color: textDark,
                                    ),
                                    children: [
                                      const TextSpan(text: 'Gapunya akun? '),
                                      WidgetSpan(
                                        alignment: PlaceholderAlignment.baseline,
                                        baseline: TextBaseline.alphabetic,
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.pushReplacementNamed(
                                              context,
                                              RegisterScreen.routeName,
                                            );
                                          },
                                          child: Text(
                                            'Daftar dulu',
                                            style: poppins(
                                              fs: 16,
                                              fw: FontWeight.w500,
                                              color: textDark,
                                            ).copyWith(
                                              decoration: TextDecoration.underline,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(height: 16 * sy),

                              // ===== CTA Masuk =====
                              SizedBox(
                                width: double.infinity,
                                height: 50 * sy,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: primary,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6 * sx),
                                    ),
                                  ),
                                  onPressed: () {
                                    final ok =
                                        _formKey.currentState?.validate() ?? false;
                                    if (ok) {
                                      // TODO: handle login
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Login clicked')),
                                      );
                                    }
                                  },
                                  child: Text(
                                    'Masuk',
                                    style: poppins(
                                      fs: 16,
                                      fw: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // ========= Bottom grabber (hitam) =========
            Positioned(
              left: 0,
              top: 778 * sy,
              child: SizedBox(
                width: size.width,
                height: 34 * sy,
                child: Center(
                  child: Container(
                    width: 146 * sx,
                    height: 5 * sy,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(100 * sx),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Label kecil di atas field
  Widget _label(
    String text,
    TextStyle Function({
      required double fs,
      required FontWeight fw,
      required Color color,
      double? height,
    }) poppins,
  ) {
    return Text(
      text,
      style: poppins(fs: 14, fw: FontWeight.w500, color: const Color(0xFF474A56)),
    );
  }

  // Reusable input dengan Outline rapi (no gapPadding)
  Widget _input({
    required TextEditingController controller,
    required String hint,
    required TextStyle Function({
      required double fs,
      required FontWeight fw,
      required Color color,
      double? height,
    }) poppins,
    required double sx,
    required double sy,
    required Color borderColor,
    required Color textColor,
    TextInputType? keyboardType,
    bool obscure = false,
    Widget? suffix,
    String? Function(String?)? validator,
  }) {
    final r = BorderRadius.circular(12 * sx);

    OutlineInputBorder _b(Color c, {double w = 1}) => OutlineInputBorder(
          borderRadius: r,
          borderSide: BorderSide(color: c, width: w),
          gapPadding: 0,
        );

    return Padding(
      padding: EdgeInsets.only(bottom: 8 * sy),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscure,
        validator: validator,
        autovalidateMode: AutovalidateMode.disabled,
        style: poppins(fs: 14, fw: FontWeight.w400, color: textColor),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle:
              poppins(fs: 14, fw: FontWeight.w400, color: const Color(0xFFC8D1E1)),
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 15 * sx,
            vertical: 12 * sy,
          ),
          suffixIcon: suffix,
          enabledBorder: _b(borderColor),
          focusedBorder: _b(borderColor, w: 1.2),
          errorBorder: _b(Colors.red),
          focusedErrorBorder: _b(Colors.red, w: 1.2),
          errorStyle: GoogleFonts.poppins(
            fontSize: 12 * sx,
            fontWeight: FontWeight.w400,
            color: Colors.red,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}
