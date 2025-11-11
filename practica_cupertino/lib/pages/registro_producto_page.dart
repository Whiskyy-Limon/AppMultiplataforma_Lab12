import 'package:flutter/cupertino.dart';

class RegistroProductoPage extends StatefulWidget {
  const RegistroProductoPage({super.key});

  @override
  State<RegistroProductoPage> createState() => _RegistroProductoPageState();
}

class _RegistroProductoPageState extends State<RegistroProductoPage> {
  final nombreController = TextEditingController();
  final precioController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('REGISTRO DE PRODUCTOS'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CupertinoTextField(
                controller: nombreController,
                placeholder: 'Nombre del producto',
              ),
              const SizedBox(height: 12),
              CupertinoTextField(
                controller: precioController,
                placeholder: 'Precio',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              CupertinoButton.filled(
                child: const Text('GUARDAR'),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
