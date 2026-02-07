import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrGenerating extends StatefulWidget {
  const QrGenerating({super.key});

  @override
  State<QrGenerating> createState() => _QrGeneratingState();
}

class _QrGeneratingState extends State<QrGenerating> {
    TextEditingController urlController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('generating'),),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if(urlController.text.isNotEmpty)
               QrImageView( data: urlController.text,size:200),
               SizedBox(height: 10,),
               Container(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: TextField(
                  controller: urlController,
                  decoration: InputDecoration(
                    hintText: 'enter your data',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    labelText: 'enter your data'
                  ),
                  
                ),
               ),
               SizedBox(height: 10,),
               ElevatedButton(onPressed: (){
                setState(() {
                  
                });
               }, child: Text('generate'))


            ],
          ),
        ),
      )
      ,
    );
  }
}