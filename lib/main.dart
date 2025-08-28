import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jadwal Sekolah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: GoogleFonts.poppins().fontFamily,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark),
        brightness: Brightness.dark,
      ),
      home: const SplashScreen(),
      scrollBehavior: const ScrollBehavior().copyWith(scrollbars: false),
    );
  }
}

// 🎬 1. Splash Screen (2 detik, Full Screen & Responsif dengan Logo Lokal)
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward().then((_) {
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Dynamic padding with minimum constraints
    final padding = EdgeInsets.symmetric(
      horizontal: screenWidth * 0.05 > 16 ? screenWidth * 0.05 : 16,
      vertical: screenHeight * 0.05 > 16 ? screenHeight * 0.05 : 16,
    );

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.black],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Opacity(
                opacity: _fadeAnimation.value,
                child: Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Center(
                    child: Padding(
                      padding: padding,
                      child: Flexible(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Responsive logo with ConstrainedBox
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: screenWidth * 0.6,
                                maxHeight: screenHeight * 0.3,
                              ),
                              child: FittedBox(
                                child: Image.asset(
                                  'assets/images/moehi.png',
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.error,
                                      size: 100,
                                      color: Colors.red,
                                    );
                                  },
                                ),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.03),
                            // Responsive text with ConstrainedBox
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: screenWidth * 0.8,
                              ),
                              child: FittedBox(
                                child: Text(
                                  'Jadwal Sekolah',
                                  style: GoogleFonts.poppins(
                                    fontSize: screenWidth > 600 ? 40 : 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.015),
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: screenWidth * 0.8,
                              ),
                              child: FittedBox(
                                child: Text(
                                  'X, XI, XII',
                                  style: GoogleFonts.poppins(
                                    fontSize: screenWidth > 600 ? 24 : 16,
                                    color: Colors.white.withOpacity(0.8),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.05),
                            // Responsive loading image or indicator
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: screenWidth * 0.3,
                                maxHeight: screenHeight * 0.15,
                              ),
                              child: FittedBox(
                                child: Image.asset(
                                  'assets/images/',
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 4.0,
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// 🏠 2. Halaman Utama (Full Screen & Responsif)
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isFooterPressed = false; // State untuk efek pressed

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Sekolah'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text("Tentang Aplikasi"),
                  content: const Text(
                      "Aplikasi ini membantu siswa melihat jadwal pelajaran kelas X, XI, dan XII dengan mudah. Cukup pilih kelas, lalu lihat jadwal harian dalam bentuk gambar yang bisa diperbesar."),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text("Tutup"),
                    )
                  ],
                ),
              );
            },
          )
        ],
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.blueGrey],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo Sekolah
              Image.asset(
                'assets/images/moehi.png',
                width: 120,
                height: 120,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.error,
                    size: 120,
                    color: Colors.red,
                  );
                },
              ),
              const SizedBox(height: 20),
              // Judul Utama
              Text(
                'Jadwal Sekolah',
                style: GoogleFonts.poppins(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.blue.withOpacity(0.5),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              // Nama Sekolah
              Text(
                'SMK MUHAMMADIYAH 1 SUKOHARJO',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),
              // Deskripsi Singkat
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  'Lihat jadwal pelajaran kelas X, XI, dan XII dengan mudah dan cepat.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ),
              const SizedBox(height: 50),
              // Tombol Lihat Jadwal
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SchedulePage(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 10,
                  shadowColor: Colors.blue.withOpacity(0.5),
                  animationDuration: const Duration(milliseconds: 300),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Lihat Jadwal',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.arrow_forward,
                      size: 18,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              // Footer (Clickable dengan ikon dan efek scale)
              InkWell(
                onTapDown: (_) => setState(() => _isFooterPressed = true),
                onTapUp: (_) => setState(() => _isFooterPressed = false),
                onTapCancel: () => setState(() => _isFooterPressed = false),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfilePage(),
                    ),
                  );
                },
                splashColor: Colors.white.withOpacity(0.3),
                highlightColor: Colors.transparent,
                child: AnimatedScale(
                  scale: _isFooterPressed ? 1.05 : 1.0,
                  duration: const Duration(milliseconds: 100),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Create by: Rakha Zain Setyawan (XI PPLG 2)',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: _isFooterPressed ? Colors.white : Colors.white.withOpacity(0.9),
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                        color: Colors.white54,
                      ),
                    ],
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

// 📅 3. Halaman Jadwal (Scrollable per Kelas)
class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  int selectedClass = 0;

  final List<String> classNames = ['X', 'XI', 'XII'];

  final List<List<String>> imageAssets = [
    [
      'assets/images/x1to.png',
      'assets/images/x2to.png',
      'assets/images/x3to.png',
      'assets/images/x4to.png',
      'assets/images/x5to.png',
      'assets/images/x6to.png',
      'assets/images/xtm1.png',
      'assets/images/xtm2.png',
      'assets/images/xtjkt1.png',
      'assets/images/xtjkt2.png',
      'assets/images/xte.png',
      'assets/images/xpplg1.png',
      'assets/images/xpplg2.png',
    ],
    [
      'assets/images/XIto1.png',
      'assets/images/XIto2.png',
      'assets/images/XIto3.png',
      'assets/images/XIto4.png',
      'assets/images/XIto5.png',
      'assets/images/XItm1.png',
      'assets/images/XIte.png',
      'assets/images/XItjkt1.png',
      'assets/images/XIpplg1.png',
      'assets/images/XIpplg2.png',
    ],
    [
      'assets/images/XIIto1.png',
      'assets/images/XIIto2.png',
      'assets/images/XIIto3.png',
      'assets/images/XIIto4.png',
      'assets/images/XIIto5.png',
      'assets/images/XIIto6.png',
      'assets/images/XIItm1.png',
      'assets/images/XIIte.png',
      'assets/images/XIItjkt1.png',
      'assets/images/XIItjkt2.png',
      'assets/images/XIIpplg1.png',
      'assets/images/XIIpplg2.png',
      'assets/images/XIIpplg3.png',
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Kelas'),
        centerTitle: true,
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Colors.grey[900]!],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: classNames.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 12.0),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedClass = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          decoration: BoxDecoration(
                            color: selectedClass == index
                                ? Colors.white.withOpacity(0.1)
                                : Colors.grey[800],
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: selectedClass == index
                                ? [
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.3),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    )
                                  ]
                                : null,
                            border: selectedClass == index
                                ? Border.all(
                                    color: Colors.white.withOpacity(0.3),
                                    width: 2,
                                  )
                                : null,
                          ),
                          child: Center(
                            child: Text(
                              'Kelas ${classNames[index]}',
                              style: TextStyle(
                                color: selectedClass == index
                                    ? Colors.white
                                    : Colors.grey[300],
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Jadwal kelas ${classNames[selectedClass]}',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: imageAssets[selectedClass].isEmpty
                    ? const Center(
                        child: Text(
                          'Tidak ada jadwal tersedia',
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                    : ListView.builder(
                        itemCount: imageAssets[selectedClass].length,
                        itemBuilder: (context, index) {
                          final String imagePath = imageAssets[selectedClass][index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: Card(
                              elevation: 6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Stack(
                                children: [
                                  Image.asset(
                                    imagePath,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: Colors.grey[800],
                                        child: const Center(
                                          child: Text(
                                            'Gambar tidak ditemukan',
                                            style: TextStyle(color: Colors.red),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  Positioned.fill(
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                ZoomableImageScreen(imagePath: imagePath),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.transparent,
                                              Colors.black.withOpacity(0.5),
                                            ],
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 16,
                                    right: 16,
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.9),
                                        borderRadius: BorderRadius.circular(100),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.5),
                                            blurRadius: 10,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: const Icon(
                                        Icons.zoom_out_map,
                                        size: 20,
                                        color: Colors.blue,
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
            ],
          ),
        ),
      ),
    );
  }
}

// 🔍 Layar Zoom
class ZoomableImageScreen extends StatelessWidget {
  final String imagePath;

  const ZoomableImageScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Kelas'),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: Colors.black,
      body: Container(
        alignment: Alignment.center,
        child: PhotoView(
          imageProvider: AssetImage(imagePath),
          backgroundDecoration: const BoxDecoration(color: Colors.black),
          minScale: PhotoViewComputedScale.contained * 0.8,
          maxScale: PhotoViewComputedScale.covered * 2.0,
          initialScale: PhotoViewComputedScale.contained,
        ),
      ),
    );
  }
}

// 📱 Halaman Profil (Versi Terbaik: Lebih Rapi dan Mengesankan)
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Pembuat'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Colors.blueGrey],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Foto Profil dengan Glow dan Gradient Border
                    Hero(
                      tag: 'profile_photo',
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Colors.blue, Colors.blue.withOpacity(0.5)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.5),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0), // Border tebal
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.asset(
                              'assets/images/rakha.png',
                              width: 160,
                              height: 160,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.person,
                                  size: 160,
                                  color: Colors.white,
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Nama dengan Shadow
                    Text(
                      'Rakha Zain Setyawan',
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: Colors.blue.withOpacity(0.5),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'XI PPLG 2 - SMK Muhammadiyah 1 Sukoharjo',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Bio Singkat (Tambahan untuk lebih mengesankan)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        'Pengembang muda yang passionate di Flutter & coding. Suka bikin app berguna untuk teman-teman sekolah!',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.7),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    // Sosmed Links dengan Card dan Efek Hover
                    _buildSocialCard(
                      icon: FontAwesomeIcons.instagram,
                      label: 'Instagram',
                      url: 'https://www.instagram.com/ka.zains',
                    ),
                    const SizedBox(height: 16),
                    _buildSocialCard(
                      icon: FontAwesomeIcons.tiktok,
                      label: 'TikTok',
                      url: 'https://tiktok.com/@kazs098',
                    ),
                    const SizedBox(height: 16),
                    _buildSocialCard(
                      icon: FontAwesomeIcons.whatsapp,
                      label: 'WhatsApp',
                      url: 'https://wa.me/+6281386820514',
                    ),
                    const SizedBox(height: 16),
                    _buildSocialCard(
                      icon: FontAwesomeIcons.github,
                      label: 'GitHub',
                      url: 'https://github.com/Rakha1019',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget untuk Social Card dengan efek pressed
  Widget _buildSocialCard({
    required IconData icon,
    required String label,
    required String url,
  }) {
    bool _isPressed = false;
    return StatefulBuilder(
      builder: (context, setState) {
        return InkWell(
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) => setState(() => _isPressed = false),
          onTapCancel: () => setState(() => _isPressed = false),
          onTap: () async {
            final Uri uri = Uri.parse(url);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Gagal membuka $label')),
              );
            }
          },
          borderRadius: BorderRadius.circular(20),
          splashColor: Colors.blue.withOpacity(0.3),
          child: Card(
            elevation: _isPressed ? 2 : 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            color: _isPressed ? Colors.blue.withOpacity(0.3) : Colors.blue.withOpacity(0.2),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FaIcon(icon, color: Colors.white, size: 28),
                  const SizedBox(width: 16),
                  Text(
                    label,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}