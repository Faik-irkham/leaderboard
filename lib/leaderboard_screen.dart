import 'dart:ui';
import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:lottie/lottie.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _podiumSlideAnimation;
  late Animation<double> _profileFadeAnimation;
  late Animation<double> _profileScaleAnimation;
  late final AnimationController _lottieController;
  bool _showLottie = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );
    _podiumSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 1.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.1, 0.4, curve: Curves.easeOutBack),
          ),
        );
    _profileFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.7, curve: Curves.easeOut),
      ),
    );
    _profileScaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.7, curve: Curves.elasticOut),
      ),
    );

    _controller.forward();

    _lottieController = AnimationController(vsync: this);
    Future.delayed(const Duration(milliseconds: 1750), () {
      if (mounted) {
        setState(() {
          _showLottie = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/leaderboard_bg.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
            child: Container(color: Colors.black.withValues(alpha: 0.2)),
          ),
        ),
        Positioned.fill(
          child: Container(color: Colors.white.withValues(alpha: 0.1)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: _buildAppBar(),
          body: SafeArea(
            child: Stack(
              children: [
                Positioned.fill(
                  child: Opacity(
                    opacity: 0.15,
                    child: CustomPaint(
                      painter: GlobalBackgroundPatternPainter(),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      SlideTransition(
                        position: _podiumSlideAnimation,
                        child: _buildPodiumNoAssets(context),
                      ),
                      const SizedBox(height: 30),
                      _buildRankListNoAssets(animationController: _controller),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        if (_showLottie)
          Positioned.fill(
            child: Lottie.asset(
              'assets/lottie/Success.json',
              controller: _lottieController,
              fit: BoxFit.cover,
              onLoaded: (composition) {
                _lottieController
                  ..duration = composition.duration
                  ..forward();
                _lottieController.addStatusListener((status) {
                  if (status == AnimationStatus.completed) {
                    if (mounted) {
                      setState(() {
                        _showLottie = false;
                        _lottieController.reset();
                      });
                    }
                  }
                });
              },
            ),
          ),
      ],
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        onPressed: () {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
        },
      ),
      title: const Text(
        'Leaderboard',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildPodiumNoAssets(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      height: 350,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            bottom: 0,
            width: screenWidth,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildPodiumBlockNoAssets(
                  place: '2',
                  height: 140,
                  width: 110,
                  baseColor: const Color(0xFF6A3DE8).withValues(alpha: 0.8),
                ),
                _buildPodiumBlockNoAssets(
                  place: '1',
                  height: 190,
                  width: 130,
                  baseColor: const Color(0xFF6A3DE8),
                ),
                _buildPodiumBlockNoAssets(
                  place: '3',
                  height: 110,
                  width: 110,
                  baseColor: const Color(0xFF6A3DE8).withValues(alpha: 0.6),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 190,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _profileFadeAnimation,
              child: ScaleTransition(
                scale: _profileScaleAnimation,
                // NAMA INDONESIA
                child: _buildWinnerProfileNoAssets(
                  name: 'Agus',
                  score: '5130',
                  place: 1,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 140,
            left: screenWidth * 0.5 - 110 - 55,
            child: FadeTransition(
              opacity: _profileFadeAnimation,
              child: ScaleTransition(
                scale: _profileScaleAnimation,
                // NAMA INDONESIA
                child: _buildWinnerProfileNoAssets(
                  name: 'Budi',
                  score: '5130',
                  place: 2,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 110,
            right: screenWidth * 0.5 - 110 - 55,
            child: FadeTransition(
              opacity: _profileFadeAnimation,
              child: ScaleTransition(
                scale: _profileScaleAnimation,
                // NAMA INDONESIA
                child: _buildWinnerProfileNoAssets(
                  name: 'Citra',
                  score: '5130',
                  place: 3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumBlockNoAssets({
    required String place,
    required double height,
    required double width,
    required Color baseColor,
  }) {
    return CustomPaint(
      size: Size(width, height),
      painter: PodiumBlockPainter(baseColor: baseColor, place: place),
      child: SizedBox(
        height: height,
        width: width,
        child: Center(
          child: Text(
            place,
            style: TextStyle(
              color: const Color(0xFF341A6C),
              fontSize: height * 0.5,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWinnerProfileNoAssets({
    required String name,
    required String score,
    required int place,
  }) {
    final double avatarSize = (place == 1) ? 80 : 70;
    final double borderSize = (place == 1) ? 88 : 78;

    final Gradient borderGradient = LinearGradient(
      colors: (place == 1)
          ? [const Color(0xFFB532F0), const Color(0xFFE534C1)]
          : [const Color(0xFF6732F0), const Color(0xFF8834E5)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );

    return Column(
      children: [
        SizedBox(
          width: 100,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Container(
                width: borderSize,
                height: borderSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: borderGradient,
                ),
              ),
              CircleAvatar(
                radius: avatarSize / 2,
                backgroundColor: const Color(0xFF3B1F5A),
                child: Icon(
                  Icons.person,
                  size: avatarSize * 0.7,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
              if (place == 1)
                Positioned(
                  top: -20,
                  child: CustomPaint(
                    size: const Size(60, 60),
                    painter: WreathPainter(),
                    child: Container(),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          score,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFFFFD700),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildRankListNoAssets({
    required AnimationController animationController,
  }) {
    final List<Map<String, String>> ranks = [
      {'name': 'Dewi Lestari', 'level': 'Lev-1', 'score': '+86'},
      {'name': 'Eka Saputra', 'level': 'Lev-2', 'score': '+86'},
      {'name': 'Fajar Nugroho', 'level': 'Lev-3', 'score': '+86'},
      {'name': 'Gita Permata', 'level': 'Lev-4', 'score': '+85'},
      {'name': 'Hari Santoso', 'level': 'Lev-5', 'score': '+84'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: ranks.asMap().entries.map((entry) {
          int index = entry.key;
          Map<String, String> rank = entry.value;

          return AnimatedListItem(
            controller: animationController,
            index: index,
            totalItems: ranks.length,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: _buildRankTileNoAssets(
                name: rank['name']!,
                level: rank['level']!,
                score: rank['score']!,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRankTileNoAssets({
    required String name,
    required String level,
    required String score,
  }) {
    const Color tileBgColor = Color(0xFF3B1F5A);
    const Color levelChipColor = Color(0xFF5A2D82);

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Container(height: 80, color: tileBgColor),
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: CustomPaint(painter: ListPatternPainter()),
            ),
          ),
          SizedBox(
            height: 80,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: const Color(0xFF4A2B78),
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: levelChipColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            level,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    score,
                    style: const TextStyle(
                      color: Color(0xFFFFD700),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.star, color: Color(0xFFFFD700), size: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------
// |               WIDGET HELPER STAGGERED                         |
// -----------------------------------------------------------------
class AnimatedListItem extends StatelessWidget {
  final AnimationController controller;
  final int index;
  final int totalItems;
  final Widget child;

  const AnimatedListItem({
    super.key,
    required this.controller,
    required this.index,
    required this.totalItems,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    const double listStartTime = 0.6;
    const double listEndTime = 1.0;
    final double listDuration = listEndTime - listStartTime;
    final double itemDelay = listDuration / totalItems;
    final double startTime = (listStartTime + index * itemDelay).clamp(
      0.0,
      1.0,
    );
    const double itemAnimationDuration = 0.3;
    final double endTime = (startTime + itemAnimationDuration).clamp(0.0, 1.0);
    final validStartTime = (startTime >= endTime)
        ? (endTime - 0.01).clamp(0.0, 1.0)
        : startTime;
    final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: Interval(validStartTime, endTime, curve: Curves.easeOut),
      ),
    );

    final slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: controller,
            curve: Interval(validStartTime, endTime, curve: Curves.easeOut),
          ),
        );

    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(position: slideAnimation, child: child),
    );
  }
}

class PodiumBlockPainter extends CustomPainter {
  final Color baseColor;
  final String place;
  PodiumBlockPainter({required this.baseColor, required this.place});
  @override
  void paint(Canvas canvas, Size size) {
    final paintFront = Paint()..color = baseColor;
    final paintTop = Paint()..color = _lighten(baseColor, 0.2);
    final paintSide = Paint()..color = _darken(baseColor, 0.1);
    const double skewX = 15;
    const double topDepth = 15;
    const double bottomDepth = 8;
    final pathFront = Path();
    pathFront.moveTo(0, topDepth);
    pathFront.lineTo(size.width - skewX, topDepth);
    pathFront.lineTo(size.width, size.height - bottomDepth);
    pathFront.lineTo(skewX, size.height);
    pathFront.close();
    canvas.drawPath(pathFront, paintFront);
    final pathTop = Path();
    pathTop.moveTo(skewX, 0);
    pathTop.lineTo(size.width - skewX, 0);
    pathTop.lineTo(size.width, topDepth);
    pathTop.lineTo(0, topDepth);
    pathTop.close();
    canvas.drawPath(pathTop, paintTop);
    final pathSide = Path();
    pathSide.moveTo(size.width - skewX, 0);
    pathSide.lineTo(size.width, topDepth);
    pathSide.lineTo(size.width, size.height - bottomDepth);
    pathSide.lineTo(size.width - skewX, size.height);
    pathSide.close();
    canvas.drawPath(pathSide, paintSide);
  }

  Color _darken(Color color, [double amount = .1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }

  Color _lighten(Color color, [double amount = .1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslLight = hsl.withLightness(
      (hsl.lightness + amount).clamp(0.0, 1.0),
    );
    return hslLight.toColor();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class WreathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFD700)
      ..style = PaintingStyle.fill;
    final double crownHeight = size.height * 0.7;
    final double crownWidth = size.width * 0.8;
    final double spikeWidth = crownWidth / 5;
    final RRect baseRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(
        (size.width - crownWidth) / 2,
        crownHeight * 0.6,
        crownWidth,
        crownHeight * 0.3,
      ),
      topLeft: const Radius.circular(5),
      topRight: const Radius.circular(5),
      bottomLeft: const Radius.circular(5),
      bottomRight: const Radius.circular(5),
    );
    canvas.drawRRect(baseRect, paint);
    for (int i = 0; i < 5; i++) {
      final spikePath = Path();
      final double startX =
          (size.width - crownWidth) / 2 + i * spikeWidth + spikeWidth / 2 - 5;
      spikePath.moveTo(startX, crownHeight * 0.6);
      spikePath.lineTo(startX - spikeWidth / 4, crownHeight * 0.3);
      spikePath.lineTo(startX + spikeWidth / 4, crownHeight * 0.3);
      spikePath.lineTo(startX, crownHeight * 0.1);
      spikePath.close();
      canvas.drawPath(spikePath, paint);
    }
    for (int i = 0; i < 5; i++) {
      final double startX =
          (size.width - crownWidth) / 2 + i * spikeWidth + spikeWidth / 2 - 5;
      canvas.drawCircle(Offset(startX, crownHeight * 0.1), 3, paint);
    }
    final paintGem = Paint()..color = Colors.redAccent;
    canvas.drawCircle(Offset(size.width / 2, crownHeight * 0.1), 5, paintGem);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GlobalBackgroundPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..style = PaintingStyle.fill;
    final random = math.Random(0);
    for (int i = 0; i < 50; i++) {
      final double x = random.nextDouble() * size.width;
      final double y = random.nextDouble() * size.height;
      final double width = 20 + random.nextDouble() * 40;
      final double height = 20 + random.nextDouble() * 40;
      final double angle = random.nextDouble() * math.pi * 2;
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(angle);
      canvas.drawOval(
        Rect.fromLTWH(-width / 2, -height / 2, width, height),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ListPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final random = math.Random(1);
    for (int i = 0; i < 10; i++) {
      final double x = random.nextDouble() * size.width;
      final double y = random.nextDouble() * size.height;
      final double width = 15 + random.nextDouble() * 25;
      final double height = 15 + random.nextDouble() * 25;
      final double angle = random.nextDouble() * math.pi * 2;
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(angle);
      canvas.drawOval(
        Rect.fromLTWH(-width / 2, -height / 2, width, height),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
