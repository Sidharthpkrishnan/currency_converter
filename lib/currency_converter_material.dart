
import 'package:flutter/material.dart';

//Create a variable that stores the currency converted value
//Create a function that multiplies the values given by the textfield 
//Store the value in a variable which we have created
//Display the variable 
class CurrencyConverterMaterialPage extends StatefulWidget{
   const CurrencyConverterMaterialPage({super.key});
      
  
  @override
  State<CurrencyConverterMaterialPage> createState() => _CurrencyConverterMaterialPageState();//state class
  
}

class _CurrencyConverterMaterialPageState extends State<CurrencyConverterMaterialPage>{
  double result =0;
 TextEditingController textEditingController = TextEditingController();

 
   @override
  Widget build(BuildContext context) {
    print("widget build");
   
    final border =const OutlineInputBorder(
                  borderSide:BorderSide(
                    color: Colors.black87,
                    width: 2.0,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.all(
                    Radius.circular(5)
                  )
                );


    return Scaffold(
      backgroundColor: const Color(0xFF607D8B),
      appBar: AppBar(
        backgroundColor:  const Color(0xFF607D8B),
        centerTitle: true,
        elevation: 0,
        title: Text("Currency Converter",
        style: TextStyle(
          color: Colors.white
          ),
        ),
        
        ),
        body:Center(
         child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            Text(
              'INR $result',
            style:const TextStyle(
              fontSize: 55,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 251, 251, 251)
              )
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: textEditingController,
                onSubmitted: (value){
                  print(value);
                },
                decoration:InputDecoration(
                  hintText: "Please enter the amount in USD",
                  hintStyle:const TextStyle(
                    color: Colors.black,
                  ),
                  prefixIcon:const Icon(Icons.monetization_on_outlined),
                  prefixIconColor: Colors.black,
                  filled: true,
                  fillColor: Colors.white,
                  focusedBorder: border,  //textfield when clicked
                  enabledBorder: border,  //texfield not clicked
                ),
                keyboardType: TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: ElevatedButton(
                onPressed:(){
                  setState(() {
                     result=double.parse(textEditingController.text)*85;
                  });
                 
                  
                }, 
                style: const ButtonStyle(
                  backgroundColor:WidgetStatePropertyAll(Colors.black),
                  foregroundColor: WidgetStatePropertyAll(Colors.white),
                  minimumSize: WidgetStatePropertyAll(
                    Size(double.infinity, 50),
                  ),
                   shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(5.0)),
                    ),
                  ),
                ),
              
                child: const Text("Convert"),
              ),
            )
          ],
        ),
       )
    );
 

  }

}

