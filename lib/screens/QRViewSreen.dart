import 'package:flutter/material.dart';
import 'package:ht_tuan_kiem_nmcd1/widgets/CustomElevatedButton.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class QRViewScreen extends StatefulWidget {
  const QRViewScreen({super.key});

  @override
  State<QRViewScreen> createState() => _QRViewScreenState();
}

class _QRViewScreenState extends State<QRViewScreen> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  Barcode? result;
  QRViewController? controller;

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    bool hasNavigatedBack = false; // Flag to track navigation

    controller.scannedDataStream.listen((scanData) {
      setState(() {
        result = scanData;
      });

      // Check if result is valid and we haven't navigated back yet
      if (result != null && !hasNavigatedBack) {
        hasNavigatedBack = true; // Set flag to true
        Navigator.pop(context, result!.code);
      }
    });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 5,
            child: QRView(
              key: qrKey,
              onQRViewCreated: _onQRViewCreated,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Expanded(
              flex: 1,
              child: Center(
                child: CustomElevatedButton(
                  loading: false,
                  onPressed: () => {Navigator.pop(context)},
                  value: "Quay lại",
                )
              ),
            ),
          )
        ],
      ),
    );
  }
}
