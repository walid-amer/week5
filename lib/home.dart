import'package:flutter/material.dart';
class Home extends StatefulWidget{
  const Home({Key?key}):super(key:key);
  @override
  State<Home> createState()=>_HomeState();

}
class _HomeState extends State<Home> {
  String _text = '';

  // The updateText method will be called when the text in the TextField changes
  void updateText(String text) {
    // we need to call the setState method, so that the state class will redraw the widget
    setState(() {
      _text = text;
    });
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
    Text('You typed: $_text', style: const TextStyle(fontSize: 18.0)),
    const SizedBox(height: 20.0,),
    SizedBox(width: 300.0, height: 50.0,
    child: TextField(
    style: const TextStyle(fontSize: 18.0),
    decoration: const InputDecoration(
    border: OutlineInputBorder(), hintText: 'Enter some text'
    ),
    onChanged: (text) {
    updateText(text);
    }, // call the updateText function
    ),
    ),
    ],
    ),
    ),
    );
  }
}
