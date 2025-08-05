import 'dart:math';

import 'package:flutter/material.dart';

import '../bmi_resultScreen/BMI_Result_Screen.dart';

class BmiScreen extends StatefulWidget {
  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {


  int age = 15;
  double weight = 45.0;
  bool isMale = true;
  double height = 100;
  String Gender = 'Male';
  var bmiResult = 23.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            color: Colors.deepPurpleAccent,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: restButton,
            icon: Icon(
              Icons.restart_alt,
              size: 30.0,
            ),
          ),
          IconButton(
            onPressed: restButton,
            icon: Icon(
              Icons.settings,
              size: 30.0,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: maleButton,
                      child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            color: isMale ? Colors.amber : Colors.grey[400],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image(
                                image: AssetImage('assets/images/male.png'),
                                height: 80.0,
                                width: 80.0,
                              ),
                              SizedBox(height: 20.0,),
                              Text(
                                'Male',
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ),
                  ),
                  SizedBox(width: 20.0),
                  Expanded(
                    child: GestureDetector(
                      onTap: femaleButton,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          color: isMale ? Colors.grey[400] : Colors.amber,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image(
                              image: AssetImage('assets/images/female.png'),
                              height: 80.0,
                              width: 80.0,
                            ),
                            SizedBox(height: 20.0,),
                            Text(
                              'Female',
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  color: Colors.grey[400],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Height',
                      style: TextStyle(
                        fontSize: 30.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '${height.round()}',
                          style: TextStyle(
                            fontSize: 40.0,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          'CM',
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: height,
                      min: 100,
                      max: 225,
                      onChanged: heightChange,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: Colors.grey[400],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'AGE',
                            style: TextStyle(
                              fontSize: 30.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FloatingActionButton(
                                onPressed: minusAgeButton,
                                mini: true,
                                child: Icon(Icons.remove),
                                heroTag: 'minusAgeButton',
                              ),
                              SizedBox(width: 10.0,),
                              Text(
                                '$age',
                                style: TextStyle(
                                  fontSize: 30.0,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              SizedBox(width: 10.0,),
                              FloatingActionButton(
                                onPressed: addAgeButton,
                                mini: true,
                                child: Icon(Icons.add),
                                heroTag: 'addAgeButton',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 10.0,),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: Colors.grey[400],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'WEIGHT',
                            style: TextStyle(
                              fontSize: 30.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FloatingActionButton(
                                onPressed: minusWeightButton,
                                mini: true,
                                child: Icon(Icons.remove),
                                heroTag: 'minusWeightButton',
                              ),
                              SizedBox(width: 10.0,),
                              Text(
                                '$weight',
                                style: TextStyle(
                                  fontSize: 30.0,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              SizedBox(width: 10.0,),
                              FloatingActionButton(
                                onPressed: addWeightButton,
                                mini: true,
                                child: Icon(Icons.add),
                                heroTag: 'addWeightButton',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.0),
                color: Colors.amber,
              ),
              child: MaterialButton(
                onPressed: calculateButton,
                height: 70.0,
                child: Text(
                  "Calculate",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void restButton(){
    setState(() {
      age = 15;
      weight = 45.0;
      isMale = true;
      height = 100;
      Gender = 'Male';
    });
  }
  void settingsButton(){
    print("Settings Button Pressed");
  }
  void calculateButton(){
    setState(() {
      bmiResult = weight / pow(height / 100, 2);
    });
    Navigator.push(
        context,
    MaterialPageRoute(
        builder: (context) => BMI_Result(
          age: age,
          weight: weight,
          bmiResult: bmiResult,
          height: height,
          gender: Gender,
        )
    ),
    );
  }
  void addAgeButton(){
    setState(() {
      age++;
    });
  }
  void minusAgeButton(){
    setState(() {
      if(age <= 12){
      }else {
        age--;
      }
    });
  }
  void addWeightButton(){
    setState(() {
      weight++;
    });
  }
  void minusWeightButton(){
    setState(() {
      if(weight <= 40){
      }else {
        weight--;
      }
    });
  }
  void maleButton(){
    setState(() {
      isMale = true;
      Gender = 'Male';
    });
  }
  void femaleButton(){
    setState(() {
      isMale = false;
      Gender = 'Female';
    });
  }
  void heightChange(height){
      setState(() {
        this.height = height;
      });
  }
}