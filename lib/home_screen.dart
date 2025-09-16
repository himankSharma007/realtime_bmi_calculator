import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _height = 170; // cm
  double _weight = 65; // kg

  // BMI calculation
  double get _bmi => _weight / ((_height / 100) * (_height / 100));

  // BMI category text with emojis
  String get _bmiCategory {
    if (_bmi < 16) return "Severely Underweight ❗";
    if (_bmi < 18.5) return "Underweight 🥗";
    if (_bmi < 25) return "Normal ✅";
    if (_bmi < 30) return "Overweight ⚠️";
    if (_bmi < 35) return "Obese 🚨";
    return "Extremely Obese 🛑";
  }

  // Color for BMI stage
  Color get _bmiColor {
    if (_bmi < 16) return Colors.blueGrey;
    if (_bmi < 18.5) return Colors.blue;
    if (_bmi < 25) return Colors.green;
    if (_bmi < 30) return Colors.orange;
    if (_bmi < 35) return Colors.red;
    return Colors.deepPurple;
  }

  // Select image based on BMI
  String get _bmiImage {
    if (_bmi < 16)
      return "images/underweight.png"; // Severely Underweight uses underweight image
    if (_bmi < 18.5) return "images/underweight.png";
    if (_bmi < 25) return "images/normal.png";
    if (_bmi < 30) return "images/overweight.png";
    if (_bmi < 35) return "images/obese.png";
    return "images/extreme.png"; // Extremely Obese
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F1F1F),
        centerTitle: true,
        title: const Text(
          "BMI Finder",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // HEIGHT SLIDER
              Text(
                "Height: ${_height.toStringAsFixed(1)} cm",
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
              Slider(
                value: _height,
                min: 100,
                max: 220,
                divisions: 120,
                activeColor: Colors.tealAccent,
                inactiveColor: Colors.grey,
                onChanged: (value) {
                  setState(() {
                    _height = value;
                  });
                },
              ),
              const SizedBox(height: 20),

              // WEIGHT SLIDER
              Text(
                "Weight: ${_weight.toStringAsFixed(1)} kg",
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
              Slider(
                value: _weight,
                min: 30,
                max: 150,
                divisions: 120,
                activeColor: Colors.tealAccent,
                inactiveColor: Colors.grey,
                onChanged: (value) {
                  setState(() {
                    _weight = value;
                  });
                },
              ),
              const SizedBox(height: 30),

              // BMI RESULT CONTAINER WITH IMAGE
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _bmiColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _bmiColor, width: 2),
                ),
                child: Column(
                  children: [
                    Text(
                      "BMI: ${_bmi.toStringAsFixed(1)}",
                      style: TextStyle(
                        color: _bmiColor,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _bmiCategory,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 20),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: ClipRRect(
                        key: ValueKey(_bmiImage),
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          _bmiImage,
                          height: 140,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // RESET BUTTON
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent.shade700,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    _height = 170;
                    _weight = 65;
                  });
                },
                icon: const Icon(Icons.refresh),
                label: const Text("Reset", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
