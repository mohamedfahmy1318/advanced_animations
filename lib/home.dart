import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _dimension = 100;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animated Foo Basics')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(height: 20),
            _containerWidget(),
            Spacer(),
            _buttonWidget(),
          ],
        ),
      ),
    );
  }

  Widget _containerWidget() {
    return Container(
      width: _dimension,
      height: _dimension,
      decoration: _getBoxDecoration(),
    );
  }

  Widget _buttonWidget() {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _dimension = _dimension == 100 ? 200 : 100;
        });
      },
      child: const Text('Animate'),
    );
  }

  BoxDecoration _getBoxDecoration() {
    return BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 10,
          offset: Offset(0, 5),
        ),
      ],
    );
  }
}
