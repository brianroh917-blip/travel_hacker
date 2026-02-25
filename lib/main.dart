import 'package:flutter/material.dart';

void main() {
  runApp(const TravelHackerApp());
}

class TravelHackerApp extends StatelessWidget {
  const TravelHackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    const mintColor = Color(0xFF3FE0C5);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel Hacker',
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Stack(
            children: [
              // 가운데 타이틀
              Center(
                child: Text(
                  'Travel Hacker',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: mintColor,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                  ),
                ),
              ),

              // 하단 고양이
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: SizedBox(
                    width: 260,
                    height: 180,
                    child: CustomPaint(
                      painter: _CatFacePainter(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.dark(
          primary: mintColor,
          secondary: mintColor,
        ),
      ),
    );
  }
}

class _CatFacePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final headPaint = Paint()..color = Colors.black;
    final earPaint = Paint()..color = Colors.black;
    final eyeWhitePaint = Paint()..color = Colors.white;
    final eyeIrisPaint = Paint()..color = const Color(0xFFFFD54F); // 노란 눈동자
    final pupilPaint = Paint()..color = Colors.black;
    final nosePaint = Paint()..color = Colors.white;
    final whiskerPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final width = size.width;
    final height = size.height;

    // 고양이 머리 (아래쪽에 숨겨진 큰 원 - 위쪽만 보이게)
    final headRadius = width * 0.55;
    final headCenter = Offset(width / 2, height);
    canvas.drawCircle(headCenter, headRadius, headPaint);

    // 귀
    final leftEarPath = Path()
      ..moveTo(width * 0.25, height * 0.35)
      ..lineTo(width * 0.15, height * 0.80)
      ..lineTo(width * 0.35, height * 0.80)
      ..close();

    final rightEarPath = Path()
      ..moveTo(width * 0.75, height * 0.35)
      ..lineTo(width * 0.65, height * 0.80)
      ..lineTo(width * 0.85, height * 0.80)
      ..close();

    canvas.drawPath(leftEarPath, earPaint);
    canvas.drawPath(rightEarPath, earPaint);

    // 눈 (위쪽을 바라보는 느낌으로 동공을 위로 배치)
    final eyeY = height * 0.55;
    final eyeOffsetX = width * 0.16;
    final leftEyeCenter = Offset(width / 2 - eyeOffsetX, eyeY);
    final rightEyeCenter = Offset(width / 2 + eyeOffsetX, eyeY);

    final eyeWhiteRadius = width * 0.09;
    final eyeIrisRadius = width * 0.065;
    final pupilRadius = width * 0.03;

    // 눈 흰자
    canvas.drawCircle(leftEyeCenter, eyeWhiteRadius, eyeWhitePaint);
    canvas.drawCircle(rightEyeCenter, eyeWhiteRadius, eyeWhitePaint);

    // 노란 홍채
    canvas.drawCircle(leftEyeCenter, eyeIrisRadius, eyeIrisPaint);
    canvas.drawCircle(rightEyeCenter, eyeIrisRadius, eyeIrisPaint);

    // 위를 바라보는 동공 (조금 위로 올림)
    final pupilOffsetY = -eyeIrisRadius * 0.4;
    final leftPupilCenter =
        Offset(leftEyeCenter.dx, leftEyeCenter.dy + pupilOffsetY);
    final rightPupilCenter =
        Offset(rightEyeCenter.dx, rightEyeCenter.dy + pupilOffsetY);

    canvas.drawCircle(leftPupilCenter, pupilRadius, pupilPaint);
    canvas.drawCircle(rightPupilCenter, pupilRadius, pupilPaint);

    // 코
    final noseCenter = Offset(width / 2, height * 0.70);
    final nosePath = Path()
      ..moveTo(noseCenter.dx, noseCenter.dy - 4)
      ..lineTo(noseCenter.dx - 5, noseCenter.dy + 4)
      ..lineTo(noseCenter.dx + 5, noseCenter.dy + 4)
      ..close();
    canvas.drawPath(nosePath, nosePaint);

    // 수염
    final whiskerY = height * 0.73;
    canvas.drawLine(
      Offset(width * 0.30, whiskerY),
      Offset(width * 0.12, whiskerY - 4),
      whiskerPaint,
    );
    canvas.drawLine(
      Offset(width * 0.30, whiskerY + 8),
      Offset(width * 0.10, whiskerY + 10),
      whiskerPaint,
    );
    canvas.drawLine(
      Offset(width * 0.70, whiskerY),
      Offset(width * 0.88, whiskerY - 4),
      whiskerPaint,
    );
    canvas.drawLine(
      Offset(width * 0.70, whiskerY + 8),
      Offset(width * 0.90, whiskerY + 10),
      whiskerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
