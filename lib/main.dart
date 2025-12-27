import 'dart:async';

import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      home: timeDataApp(),
    );
  }
}

// ignore: camel_case_types
class timeDataApp extends StatefulWidget {
  const timeDataApp({super.key});

  @override
  State<timeDataApp> createState() => _timeDataAppState();
}



class _timeDataAppState extends State<timeDataApp> {

String year = "";
String month = "";
String day = "";
String dayOfWeek = "";
int hour = 0;
String minute = "";
String second = "";

  changeEverySecond() {
    Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        year = DateTime.now().year.toString();
        month = DateTime.now().month.toString();
        if(month=="12"){

          month="December";
        }else if(month=="11"){

          month="November";
        }else if(month=="10"){

          month="October";
        }else if(month=="9"){

          month="September";
        }else if(month=="8"){

          month="August";
        }else if(month=="7"){

          month="July";
        }else if(month=="6"){

          month="June";
        }else if(month=="5"){

          month="May";
        }else if(month=="4"){

          month="April";
        }else if(month=="3"){

          month="March";
        }else if(month=="2"){

          month="February";
        }else if(month=="1"){

          month="January";
        }
        day = DateTime.now().day.toString();
        dayOfWeek = DateTime.now().weekday.toString();
        if(dayOfWeek=="7"){

          dayOfWeek="Sunday";
        }else if(dayOfWeek=="6"){

          dayOfWeek="Saturday";
        }else if(dayOfWeek=="5"){

          dayOfWeek="Friday";
        }else if(dayOfWeek=="4"){

          dayOfWeek="Thursday";
        }else if(dayOfWeek=="3"){

          dayOfWeek="Wednesday";
        }else if(dayOfWeek=="2"){

          dayOfWeek="Tuesday";
        }else if(dayOfWeek=="1"){

          dayOfWeek="Monday";
        }
        hour = DateTime.now().hour;
        minute = DateTime.now().minute.toString();
        second = DateTime.now().second.toString();
      });
    });
  }


  @override
  void initState() {
    super.initState();
    changeEverySecond();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Time Data App',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 27),
        ),
        backgroundColor: Color.fromARGB(255, 57, 73, 80),
      ),
      backgroundColor: Color.fromARGB(255, 33, 40, 43 ),
      body: 
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Today's Date is $dayOfWeek",
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
            SizedBox(height: 20),
            Text(
              '$month $day, $year',
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
            Text(
              '${hour.toString().padLeft(2, '0')}:${minute.padLeft(2, '0')}:${second.padLeft(2, '0')}',
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
            Text(
              'HEllO WORLD',
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ],
        ),
      )
    );
  }
}
