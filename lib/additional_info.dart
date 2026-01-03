import 'package:flutter/material.dart';

class AdditionalInfo extends StatelessWidget {
  final IconData icons;
  final String weather;
  final String value;
  const AdditionalInfo({super.key,

    required this.icons,
    required this.weather,
    required this.value,


  });

  @override
  Widget build(BuildContext context) {
    return

        Padding(
          padding: EdgeInsets.all(06),
          child: Container(
            child: Column(
              children: [
                Icon(icons,size: 35,),
                SizedBox(height: 15,),
                Text(weather,style: TextStyle(
                  fontSize: 16,
                ),),
                SizedBox(height: 15,),
                Text(value,style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),),


              ],
            ),
          ),
        );


  }
}
