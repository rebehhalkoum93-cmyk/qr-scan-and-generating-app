import 'package:flutter/material.dart';
import 'package:qr_app/qr_generating.dart';
import 'package:qr_app/qr_scanning.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QR generate and scan',
     debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title:Text('QR generate and scan'),backgroundColor: Colors.blue,),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
setState(() {
    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>QrScanning()));

});

            }, child: Text("scan")),
            SizedBox(height: 30,),
             ElevatedButton(onPressed: (){
              setState(() {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>QrGenerating()));

});
             }, child: Text("generate"))

          ],
        ),
      ),
    );
  }
}

