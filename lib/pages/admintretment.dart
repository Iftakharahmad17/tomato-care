import 'package:flutter/material.dart';

class Admintretment extends StatefulWidget {
  const Admintretment({super.key});

  @override
  State<Admintretment> createState() => _AdmintretmentState();
}

class _AdmintretmentState extends State<Admintretment> {
  final Map<String, String> diseaseTreatments = {
    'Tomato Bacterial Spot': 'Use copper-based bactericides, remove infected leaves, and rotate crops.',
    'Tomato Early Blight': 'Apply fungicides, practice crop rotation, and avoid overhead watering.',
    'Tomato Healthy': 'No treatment needed, maintain good agricultural practices.',
    'Tomato Late Blight': 'Use fungicides containing chlorothalonil or mancozeb, remove infected plants.',
    'Tomato Leaf Mold': 'Use fungicides, improve air circulation, and avoid wetting leaves.',
    'Tomato Septoria Leaf Spot': 'Apply fungicides, remove affected leaves, and use resistant varieties.',
    'Tomato Spider Mites': 'Spray miticides or insecticidal soap, encourage natural predators like ladybugs.',
    'Tomato Target Spot': 'Apply fungicides, remove infected debris, and improve field sanitation.',
    'Tomato Mosaic Virus': 'Remove and destroy infected plants, sanitize tools, and use resistant varieties.',
    'Tomato Yellow Leaf Curl': 'Control whiteflies (vector), remove infected plants, and use resistant varieties.',
  };

  String? _selectedDisease;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tomato Disease Treatments',style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const Text(
              'Select a disease to see treatment recommendations:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: diseaseTreatments.keys.map((disease) {
                  return Card(
                    child: ListTile(
                      title: Text(disease),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        setState(() {
                          _selectedDisease = disease;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            if (_selectedDisease != null) ...[
              const Divider(),
              Text(
                'Treatment for $_selectedDisease:',
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue),
              ),
              const SizedBox(height: 8),
              Text(
                diseaseTreatments[_selectedDisease!]!,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
