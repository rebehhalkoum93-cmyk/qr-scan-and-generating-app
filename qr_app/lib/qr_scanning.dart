import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';


class QrScanning extends StatefulWidget {
  const QrScanning({super.key});

  @override
  State<QrScanning> createState() => _QrScanningState();
}

class _QrScanningState extends State<QrScanning> {
  String inf= 'readed data';
  Future<void> scanqr()async{
    try{
      final qrcode=await FlutterBarcodeScanner.scanBarcode("#ffff66", 'Cancel', true, ScanMode.QR) ;
      if(!mounted)return;
      setState(() {
        this.inf=qrcode.toString();
      });

    }on PlatformException{
      inf='error';

    }
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('scanning'),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$inf',style: TextStyle(color: Colors.black),),
            ElevatedButton(onPressed: (){
              setState(() {
                
              });
            }, child: Text('scan'))

          ],
        ),
      ),
    );
  }
}