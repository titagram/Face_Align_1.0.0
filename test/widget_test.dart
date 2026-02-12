import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:face_detection_section14/painters/face_detector_painter.dart';

void main() {
  test('isFaceFrontal returns true for frontal face', () {
    final face = Face(
      boundingBox: const Rect.fromLTWH(0, 0, 100, 100),
      landmarks: {},
      contours: {},
      headEulerAngleX: 0,
      headEulerAngleY: 5, // < 10
      headEulerAngleZ: 5, // < 10
      smilingProbability: 0,
      leftEyeOpenProbability: 0,
      rightEyeOpenProbability: 0,
      trackingId: 0,
    );
    expect(face.isFaceFrontal(), isTrue);
  });

  test('isFaceFrontal returns false for non-frontal face (yaw)', () {
    final face = Face(
      boundingBox: const Rect.fromLTWH(0, 0, 100, 100),
      landmarks: {},
      contours: {},
      headEulerAngleX: 0,
      headEulerAngleY: 15, // > 10
      headEulerAngleZ: 0,
      smilingProbability: 0,
      leftEyeOpenProbability: 0,
      rightEyeOpenProbability: 0,
      trackingId: 0,
    );
    expect(face.isFaceFrontal(), isFalse);
  });

  test('isFaceFrontal returns false for non-frontal face (roll)', () {
    final face = Face(
      boundingBox: const Rect.fromLTWH(0, 0, 100, 100),
      landmarks: {},
      contours: {},
      headEulerAngleX: 0,
      headEulerAngleY: 0,
      headEulerAngleZ: 15, // > 10
      smilingProbability: 0,
      leftEyeOpenProbability: 0,
      rightEyeOpenProbability: 0,
      trackingId: 0,
    );
    expect(face.isFaceFrontal(), isFalse);
  });
}
