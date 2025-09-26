import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:camera/camera.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:tflite_flutter_helper/tflite_flutter_helper.dart';
import 'package:mnnit_smart_campus/models/detection.dart';

class ObjectDetectionService with ChangeNotifier {
  CameraController? _cameraController;
  Interpreter? _interpreter;
  bool _isDetecting = false;
  List<Detection> _detections = [];
  List<String> _labels = [];

  CameraController? get cameraController => _cameraController;
  bool get isDetecting => _isDetecting;
  List<Detection> get detections => _detections;

  Future<void> initializeCamera() async {
    final cameras = await availableCameras();
    _cameraController = CameraController(
      cameras[0],
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await _cameraController?.initialize();
    await loadModel();
    notifyListeners();
  }

  Future<void> loadModel() async {
    try {
      final interpreter = await Interpreter.fromAsset('assets/tflite/yolov5s.tflite');
      _interpreter = interpreter;

      // Load labels
      final labelData = await DefaultAssetBundle.of(ui.PlatformAssetBundle())
          .loadString('assets/tflite/labels.txt');
      _labels = labelData.split('\n');

    } catch (e) {
      if (kDebugMode) {
        print('Failed to load model: $e');
      }
    }
  }

  void toggleDetection() {
    _isDetecting = !_isDetecting;
    if (_isDetecting) {
      _startDetection();
    } else {
      _stopDetection();
    }
    notifyListeners();
  }

  void _startDetection() {
    if (_cameraController == null || _interpreter == null) return;

    _cameraController!.startImageStream((CameraImage image) {
      if (!_isDetecting) return;

      _processImage(image);
    });
  }

  void _stopDetection() {
    _cameraController?.stopImageStream();
    _detections.clear();
    notifyListeners();
  }

  Future<void> _processImage(CameraImage image) async {
    try {
      final inputTensor = _interpreter!.getInputTensor(0);
      final inputShape = inputTensor.shape;

      // Convert image to tensor
      final imageBuffer = TensorImage.fromBitmap(
        await _convertCameraImageToBitmap(image),
      );

      imageBuffer = ImageProcessorBuilder()
          .add(ResizeOp(inputShape[1], inputShape[2], ResizeMethod.BILINEAR))
          .add(NormalizeOp(0, 255))
          .build()
          .process(imageBuffer);

      // Run inference
      final output = List.filled(1, List.filled(25200, List.filled(85, 0.0)))
          .reshape([1, 25200, 85]);

      _interpreter!.run(imageBuffer.buffer, output);

      // Process results
      _detections = _processOutput(output);
      notifyListeners();

    } catch (e) {
      if (kDebugMode) {
        print('Error processing image: $e');
      }
    }
  }

  List<Detection> _processOutput(List<List<List<double>>> output) {
    final detections = <Detection>[];
    const confidenceThreshold = 0.5;

    for (int i = 0; i < output[0].length; i++) {
      final detection = output[0][i];
      final confidence = detection[4];

      if (confidence > confidenceThreshold) {
        // Find class with highest probability
        double maxClassProb = 0;
        int classId = 0;

        for (int j = 5; j < detection.length; j++) {
          if (detection[j] > maxClassProb) {
            maxClassProb = detection[j];
            classId = j - 5;
          }
        }

        final finalConfidence = confidence * maxClassProb;
        if (finalConfidence > confidenceThreshold) {
          detections.add(Detection(
            label: _labels[classId],
            confidence: finalConfidence,
            x: detection[0],
            y: detection[1],
            width: detection[2],
            height: detection[3],
          ));
        }
      }
    }

    return detections;
  }

  Future<ui.Image> _convertCameraImageToBitmap(CameraImage image) async {
    final completer = Completer<ui.Image>();
    // Implementation for converting CameraImage to ui.Image
    // This would involve platform-specific code
    return completer.future;
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _interpreter?.close();
    super.dispose();
  }
}