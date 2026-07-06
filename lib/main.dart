import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});



  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  var wtController = TextEditingController();
  var ftController = TextEditingController();
  var inchController = TextEditingController();
  var result = "";
  var bgColor = Colors.indigo.shade200;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(


        title: Text('Body Mass Index Calculator'),
      ),
      body: Container(
        width: 300,
        child: Container(
          color: bgColor,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                const Text('BMI',
                    style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700)
                ), //text, TextStyle

                SizedBox(height: 21),

                TextField(
                    controller: wtController,
                    decoration: InputDecoration(
                      label: Text('Enter your Weight in kgs'),
                      prefixIcon: Icon(Icons.line_weight),
                    ),
                    keyboardType: TextInputType.numberWithOptions()
                ),
                SizedBox(height: 11),
                TextField(
                    controller: ftController,
                    decoration: InputDecoration(
                      label: Text('Enter your Height in ft'),
                      prefixIcon: Icon(Icons.line_weight),
                    ),
                    keyboardType: TextInputType.numberWithOptions()
                ),
                SizedBox(height: 11),
                TextField(
                    controller: inchController,
                    decoration: InputDecoration(
                      label: Text('Enter your Height in Inches'),
                      prefixIcon: Icon(Icons.line_weight),
                    ),
                    keyboardType: TextInputType.numberWithOptions()
                ),
                SizedBox(height: 16),

                ElevatedButton(onPressed: () {
                  var wt = wtController.text.toString();
                  var ft = ftController.text.toString();
                  var inch = inchController.text.toString();
                  if (wt != "" && ft != "" && inch != "") {
                    //BMI calculation

                    var iWt = int.parse(wt);
                    var iFt = int.parse(ft);
                    var iInch = int.parse(inch);
                    var tInch = (iFt * 12) + iInch;

                    var tCm = tInch*2.54;

                    var tM = tCm / 100;
                    var bmi = iWt / (tM * tM);

                    var msg = "";
                    if (bmi > 25) {
                      msg = "You are Overweight!";
                      bgColor = Colors.orangeAccent.shade100;
                    } else if (bmi < 18) {
                      msg = "You are Underweight!";
                      bgColor = Colors.redAccent.shade100;
                    }
                    else {
                      msg = "You are Healthy!";
                      bgColor = Colors.greenAccent.shade100;
                    }
                    setState(() {
                      result = "$msg \n Your BMI is: ${bmi.toStringAsFixed(2)}";
                    });
                  }
                  else {
                    setState(() {
                      result = " Please fill all the required fields!";
                    });
                  }
                }, child: Text('Calculate',)),

                SizedBox(height: 11),

                Text(result, style: TextStyle(fontSize: 19))
              ],
            ),
          ),
        ),
      ),
    );
  }

}
