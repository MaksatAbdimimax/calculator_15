import 'package:calculator_15/colors.dart';
import 'package:flutter/material.dart';

class  CalculatorScreen extends StatefulWidget {
  const  CalculatorScreen({super.key});

  @override
  State< CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State< CalculatorScreen> {
  String result = '';
  String firstValue = '0';
  String secondValue = '0';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child  :  Scaffold(
        backgroundColor: AppColors().background,
        body: Column(
          children: [
            Text(
              result,
              style: TextStyle(fontSize: 40, color: Colors.white),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                buildCalcButton('7', onTap: (){
                  setState(() {});
                  if (result =='0'){
                    result = '';
                  }
                  result += '7';
                }),
                buildCalcButton('8', onTap: (){
                  setState(() {

                  });
                  result += '8';
                }),
                buildCalcButton('9', onTap: (){
                  setState(() {

                  });
                  result += '9';
                }),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                buildCalcButton('c', color: AppColors().grey, onTap: (){
                  firstValue = result;
                  result = '';
                  firstValue = '0';
                  secondValue = '0';
                  setState(() {

                  });
                }),
                buildCalcButton('+', color: AppColors().orange, onTap: (){
                  firstValue = result;
                  result = '';
                }),
                buildCalcButton('=', color: AppColors().orange, onTap: (){
                  secondValue = result;
                  final resultV = int.parse(firstValue) + int.parse(secondValue);
                  result = resultV.toString();
                  setState(() {

                  });
                }),

              ],
            )
          ],
        ),
      ),
    );
  }

  Widget buildCalcButton(String text, {Color? color, Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(

                  padding: EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: color?? AppColors().darkBlue,
                    borderRadius:
                      BorderRadius.circular(30),
                  ),
                  child: Text(
                    text,
                    style: TextStyle(fontSize: 30, color: Colors.white),
                  ),
                ),
    );
  }
}
