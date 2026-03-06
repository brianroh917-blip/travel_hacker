import 'package:flutter/material.dart';
import 'dart:async';

void main() => runApp(const MaterialApp(
  home: LoadingScreen(),
  debugShowCheckedModeBanner: false,
));

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _groomingAnimation;
  late Animation<int> _percentageAnimation; // 퍼센트 숫자를 위한 애니메이션

  @override
  void initState() {
    super.initState();

    // 1. 전체 로딩 시간 (4초)
    _controller = AnimationController(
      duration: const Duration(milliseconds: 4000),
      vsync: this,
    );

    // 2. 움직임 각도 줄이기 (0.12 -> 0.08로 더 부드럽게!)
    _groomingAnimation = TweenSequence([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 0.08).chain(CurveTween(curve: Curves.easeOutQuart)),
        weight: 30,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 0.08, end: -0.08).chain(CurveTween(curve: Curves.easeInOutSine)),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: Tween(begin: -0.08, end: 0.0).chain(CurveTween(curve: Curves.easeInQuart)),
        weight: 30,
      ),
    ]).animate(_controller);

    // 3. 퍼센트 숫자 애니메이션 (0부터 100까지)
    _percentageAnimation = IntTween(begin: 0, end: 100).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );

    _controller.forward();

    // 로딩 완료 후 이동
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const MapScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        alignment: Alignment.center,
        children: [
          // [TRAVEL HACKER 로고]
          Positioned(
            top: 80,
            child: Image.asset(
              'assets/Travel_Hacker_Logo.png',
              width: 800, // 너무 크면 화면 밖으로 나가서 250으로 다시 조정했어!
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, color: Colors.white),
            ),
          ),

          // [정지된 까망이 이미지] - 회전(Rotation) 기능을 뺐어!
          Positioned(
            bottom: -200, // 화면 하단에 크게 배치해서 시선이 위로 향하게 함
            child: Image.asset(
              'assets/loading_cat.png',
              width: 350,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Text("이미지 없음", style: TextStyle(color: Colors.white)),
            ),
          ),

          // [로딩 퍼센트 숫자]
          Positioned(
            bottom: 300, // 고양이 머리 위쪽 적당한 위치
            child: AnimatedBuilder(
              animation: _percentageAnimation,
              builder: (context, child) {
                return Text(
                  "${_percentageAnimation.value}%",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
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

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Travel Hacker Map", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: const Center(
        child: Text(
          "📍 지도가 준비되었습니다!",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}