import 'package:flutter/material.dart';
import 'package:hexcoder/constants.dart';

class BMICalculatorPage extends StatefulWidget {
  const BMICalculatorPage({super.key});

  @override
  State<BMICalculatorPage> createState() => _BMICalculatorPageState();
}

class _BMICalculatorPageState extends State<BMICalculatorPage> {

  bool isMale = true;
  int height = 183;
  int weight = 74;
  int age = 30;
  double bmi = 0;

  double calculateBMI({required int weight, required int height}) {
    double heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  Color getBMICategoryColor(double bmi) {
    if (bmi < 18.5) {
      return Colors.blue; // Underweight
    } else if (bmi < 25) {
      return Colors.green; // Normal weight
    } else if (bmi < 30) {
      return Colors.orange; // Overweight
    } else {
      return Colors.red; // Obesity
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        foregroundColor: kActiveTextColor,
        title: const Text("BMI Calculator"),
        centerTitle: true,
      ),
      backgroundColor: kBackgroundColor,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isMale = true;
                              });
                              var bmiValue = calculateBMI(
                                weight: weight, 
                                height: height
                              );
                              setState(() {
                                bmi = bmiValue;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: isMale 
                                ? kSelectedTileBorderDecoration 
                                : kTileBorderDecoration,
                              child: const Column(
                                children: [
                                  Icon(Icons.male, size: 36, color: kActiveTextColor),
                                  Text(
                                    "Male",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: kActiveTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isMale = false;
                              });
                              var bmiValue = calculateBMI(
                                weight: weight, 
                                height: height
                              );
                              setState(() {
                                bmi = bmiValue;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: !isMale 
                                ? kSelectedTileBorderDecoration 
                                : kTileBorderDecoration,
                              child: const Column(
                                children: [
                                  Icon(
                                    Icons.female,
                                    size: 36,
                                    color: kActiveTextColor,
                                  ),
                                  Text(
                                    "Female",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: kActiveTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Container(
                      decoration: kTileBorderDecoration,
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          const Text(
                            "Height",
                            style: TextStyle(color: kActiveTextColor),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "$height", 
                                style: const TextStyle(
                                  color: kActiveTextColor,
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text("cm", style: TextStyle(color: kActiveTextColor)),
                            ],
                          ),
                          Slider(
                            min: 60,
                            max: 250,
                            value: height.toDouble(),
                            onChanged: (value) {
                              setState(() {
                                height = value.toInt();
                              });
                              var bmiValue = calculateBMI(
                                weight: weight, 
                                height: height
                              );
                              setState(() {
                                bmi = bmiValue;
                              });
                            },
                            thumbColor: kButtonColor,
                            activeColor: kButtonColor ,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Container(
                            decoration: kTileBorderDecoration,
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              children: [
                                const Text(
                                  "Weight",
                                  style: TextStyle(color: kActiveTextColor),
                                ),
                                Text(
                                  "$weight",
                                  style: const TextStyle(
                                    color: kActiveTextColor,
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    FloatingActionButton(
                                      elevation: 0,
                                      backgroundColor: kBackgroundColor,
                                      shape: ShapeBorder.lerp(
                                        CircleBorder(),
                                        CircleBorder(),
                                        0.5,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (weight > 10) weight--;
                                        });
                                        var bmiValue = calculateBMI(
                                          weight: weight, 
                                          height: height
                                        );
                                        setState(() {
                                          bmi = bmiValue;
                                        });
                                      },
                                      child: Icon(Icons.remove, color: kActiveTextColor,),
                                    ),
                                    const SizedBox(width: 5),
                                    FloatingActionButton(
                                      elevation: 0,
                                      backgroundColor: kBackgroundColor,
                                      shape: ShapeBorder.lerp(
                                        CircleBorder(),
                                        CircleBorder(),
                                        0.5,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (weight < 300) weight++;
                                        });
                                        var bmiValue = calculateBMI(
                                          weight: weight, 
                                          height: height
                                        );
                                        setState(() {
                                          bmi = bmiValue;
                                        });
                                      },
                                      child: Icon(Icons.add, color: kActiveTextColor,),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Container(
                            decoration: kTileBorderDecoration,
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Text(
                                  "Age",
                                  style: TextStyle(color: kActiveTextColor),
                                ),
                                Text(
                                  "$age",
                                  style: const TextStyle(
                                    color: kActiveTextColor,
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    FloatingActionButton(
                                      elevation: 0,
                                      backgroundColor: kBackgroundColor,
                                      shape: ShapeBorder.lerp(
                                        CircleBorder(),
                                        CircleBorder(),
                                        0.5,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (age > 1) age--;
                                        });
                                        var bmiValue = calculateBMI(
                                          weight: weight, 
                                          height: height
                                        );
                                        setState(() {
                                          bmi = bmiValue;
                                        });
                                      },
                                      child: Icon(Icons.remove, color: kActiveTextColor,),
                                    ),
                                    const SizedBox(width: 10),
                                    FloatingActionButton(
                                      elevation: 0,
                                      backgroundColor: kBackgroundColor,
                                      shape: ShapeBorder.lerp(
                                        CircleBorder(),
                                        CircleBorder(),
                                        0.5,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (age < 120) age++;
                                        });
                                        var bmiValue = calculateBMI(
                                          weight: weight, 
                                          height: height
                                        );
                                        setState(() {
                                          bmi = bmiValue;
                                        });
                                      },
                                      child: Icon(Icons.add, color: kActiveTextColor,),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Container(
                      decoration: kTileBorderDecoration,
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          const Text(
                            "BMI",
                            style: TextStyle(color: kActiveTextColor),
                          ),
                          Text(
                            bmi.toStringAsFixed(1),
                            style: TextStyle(
                              color: getBMICategoryColor(bmi),
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}