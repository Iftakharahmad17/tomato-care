import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../utils/TFLiteClassifier.dart';

class UploadImage extends StatefulWidget {
  const UploadImage({Key? key}) : super(key: key);

  @override
  State<UploadImage> createState() => _UploadImageState();
}

class _UploadImageState extends State<UploadImage> {
  final ImagePicker _picker = ImagePicker();
  XFile? image;
  String predictionResult = "";
  String confidenceResult = "";

  Future<void> _pickImage(ImageSource source) async {
    final pickedImage = await _picker.pickImage(source: source);
    if (pickedImage == null) return;

    setState(() {
      image = pickedImage;
      predictionResult = "Loading...";
      confidenceResult = "";
    });

    try {
      final classifier = TFLiteClassifier();
      await classifier.loadModel();

      ClassificationResult result = await classifier.classify(File(pickedImage.path));
      setState(() {
        if (result.confidence < 0.9) {
          predictionResult = "Not sure — image may not be a tomato leaf.";
          confidenceResult = "";
        } else {
          predictionResult = "Prediction: ${result.label}";
          confidenceResult = "Confidence: ${(result.confidence * 100).toStringAsFixed(2)}%";
        }
      });
    } catch (e) {
      setState(() {
        predictionResult = "Error during classification: $e";
        confidenceResult = "";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            height: size.height * 0.4,
            width: size.width,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: image == null
                      ? const AssetImage('assets/background.jpg')
                      : FileImage(File(image!.path)) as ImageProvider,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            top: size.height * 0.35,
            height: size.height * 0.65,
            width: size.width,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(36.0),
                  topRight: Radius.circular(36.0),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 80),
                  const Text(
                    'Prediction',
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    predictionResult,
                    style: const TextStyle(fontSize: 18, color: Colors.black87),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    confidenceResult,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.orange,
                              shadowColor: Colors.orange,
                              elevation: 10.0,
                              shape: const CircleBorder(),
                              padding: const EdgeInsets.all(16.0),
                            ),
                            child: const Icon(Icons.camera_alt, size: 35, color: Colors.orange),
                            onPressed: () => _pickImage(ImageSource.camera),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(top: 20.0),
                            child: Text('Take Photo', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      const SizedBox(width: 60),
                      Column(
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.blue,
                              shadowColor: Colors.blue,
                              elevation: 10.0,
                              shape: const CircleBorder(),
                              padding: const EdgeInsets.all(16.0),
                            ),
                            child: const Icon(Icons.photo, size: 35, color: Colors.blue),
                            onPressed: () => _pickImage(ImageSource.gallery),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(top: 20.0),
                            child: Text('Gallery', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
