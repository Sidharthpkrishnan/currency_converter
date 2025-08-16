import 'package:currency_converter/main.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;






class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {

  dynamic resp = null;
  @override
  Widget build(BuildContext context) {
     return Scaffold(
      body:Center(
        child: Column(
          children: [
            ElevatedButton(onPressed: ()async{
                  final data = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/albums/1'));
            },child: Text("click me"), )
          ],
        ),
      ),);

  }
}