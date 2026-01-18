import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class ClassificationResult {
  final String label;
  final double confidence;

  ClassificationResult(this.label, this.confidence);
}

class TFLiteClassifier {
  late Interpreter _interpreter;
  late List<String> _labels;
  final int inputSize = 224;

  Future<void> loadModel() async {
    _interpreter = await Interpreter.fromAsset('assets/model.tflite');
    final rawLabels = await rootBundle.loadString('assets/labels.txt');
    _labels = rawLabels.split('\n');
  }

  Future<img.Image> _loadImage(File file) async {
    final bytes = await file.readAsBytes();
    return img.decodeImage(bytes)!;
  }

  Float32List _imageToByteListFloat32(img.Image image) {
    var resized = img.copyResize(image, width: inputSize, height: inputSize);
    var input = Float32List(inputSize * inputSize * 3);
    var bufferIndex = 0;

    for (int y = 0; y < inputSize; y++) {
      for (int x = 0; x < inputSize; x++) {
        final pixel = resized.getPixel(x, y);
        final red = pixel.r;
        final green = pixel.g;
        final blue = pixel.b;

        input[bufferIndex++] = (red / 127.5) - 1.0;
        input[bufferIndex++] = (green / 127.5) - 1.0;
        input[bufferIndex++] = (blue / 127.5) - 1.0;
      }
    }

    return input;
  }

  Future<ClassificationResult> classify(File imageFile) async {
    final image = await _loadImage(imageFile);
    final input = _imageToByteListFloat32(image);

    var inputShape = _interpreter.getInputTensor(0).shape;
    var outputShape = _interpreter.getOutputTensor(0).shape;

    var inputTensor = input.reshape([1, inputSize, inputSize, 3]);
    var output = List.filled(outputShape[1], 0.0).reshape([1, outputShape[1]]);

    _interpreter.run(inputTensor, output);

    var probabilities = output[0];
    var indexed = List.generate(probabilities.length, (i) => i);
    indexed.sort((a, b) => probabilities[b].compareTo(probabilities[a]));

    final top1 = indexed[0];
    final label = _labels[top1];
    final confidence = probabilities[top1];

    return ClassificationResult(label, confidence);
  }
}
