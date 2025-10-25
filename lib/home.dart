import'package:flutter/material.dart';
class MyTextField extends StatelessWidget {
  Function(String) f; // hold a variable function
  String hint; // holds the hintText of the TextField

  MyTextField({required this.hint, required this.f, super.key,});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 300.0, height: 50.0,
      child: TextField(
        style: const TextStyle(fontSize: 18.0),
        decoration: InputDecoration(
            border: const OutlineInputBorder(), hintText: hint
        ),
        onChanged: (text) { f(text);}, // call the variable function
      ),
    );
  }
}

class Home extends StatefulWidget{
  const Home({Key?key}):super(key:key);
  @override
  State<Home> createState()=>_HomeState();

}
class _HomeState extends State<Home> {
  String image = 'assets/a1.jpeg';
  // add a list of image assets
  List<String> images = [
    'assets/a1.jpeg',
    'assets/a2.jpeg',
    'assets/a3.jpeg',
    'assets/a4.jpeg'
  ];
  // a static counter to keep track of which image will be displayed when we press the button
  static int count = 0;


  String _text = '';
  double _x = -1, _y = -1;

  void updateText() {
    setState(() {
      if (_x == -1 || _y == -1) {
        _text = 'Please fill all fields';
      }
      else {
        _text = (_x + _y).toString();
      }

      // update counter so that it doesn't exceed list length - 1
      count = (count + 1) % images.length;
      image = images[count];
    });
  }
  void updateX(String x) {
    if (x.trim() == '') {
      _x = -1;
    }
    else {
      _x = double.parse(x);
    }
  }

  void updateY(String y) {
    if (y.trim() == '') {
      _y = -1;
    }
    else {
      _y = double.parse(y);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('week5'),
        centerTitle: true,
      ),
        body: Center(
          child: Column(
            children: [
              const SizedBox(height: 20.0),
              Text('Sum: $_text', style: const TextStyle(fontSize: 18.0)),
              const SizedBox(height: 20.0),
              MyTextField(f: updateX, hint: 'Enter X'),
              const SizedBox(height: 20.0),
              MyTextField(f: updateY, hint: 'Enter Y'),
              const SizedBox(height: 20.0),
              ElevatedButton(
                  onPressed: () {updateText();},
                  child: Text('SUM', style: TextStyle(fontSize: 24.0),)
              ),
                  Image.asset(image, width: 250.0, height: 250.0) // add image to screen


            ],
          ),
        )


    );
  }
}