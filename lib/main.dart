import 'package:flutter/material.dart';
import 'package:currency_converter/currency_converter_material.dart';

void main(){
   runApp(const MyApp());               //we are giving const because we dont need to flutter to rebuild the widget
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});             //key is a class that helps to identify and differentiate widgets(consider each widget with unique id)
                                        //key is mostly used in updation and stuff
  @override
  Widget build(BuildContext context){
    return  MaterialApp( 
       home: const CurrencyConverterMaterialPage(),
    );
  }
}