import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

// Abre a câmera e devolve o primeiro código de barras lido
class TelaScanner extends StatefulWidget {
  const TelaScanner({super.key});

  @override
  State<TelaScanner> createState() => _TelaScannerState();
}

class _TelaScannerState extends State<TelaScanner> {
  bool _lido = false;

  void _aoDetectar(BarcodeCapture captura) {
    final codigo = captura.barcodes.firstOrNull?.rawValue;

    // A câmera detecta várias vezes seguidas, mas a tela só pode fechar uma
    if (codigo == null || _lido) return;
    _lido = true;
    Navigator.pop(context, codigo);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aponte para o código')),
      body: MobileScanner(onDetect: _aoDetectar),
    );
  }
}
