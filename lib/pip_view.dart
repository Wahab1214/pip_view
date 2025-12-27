import 'package:flutter/material.dart';
import 'package:pip_view/pip_view.dart';

class PIP extends StatefulWidget {
  const PIP({super.key});

  @override
  State<PIP> createState() => _PIPState();
}

class _PIPState extends State<PIP> {
  @override
  Widget build(BuildContext context) {

    return PIPView(
      builder: (context, isFloating) {
        return Scaffold(
          resizeToAvoidBottomInset: !isFloating,
          appBar: isFloating ? null : AppBar(title: const Text('Pip View')),
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center, // Center alignment
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'This is the Pip Window',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 50),
                    MaterialButton(
                      onPressed: () {
                        PIPView.of(context)?.presentBelow(const BackGroundScreen());
                      },
                      color: Colors.blue,
                      textColor: Colors.white,
                      child: const Text('Start Floating!'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class BackGroundScreen extends StatelessWidget {
  const BackGroundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: const Center(
        child: Text(
          'This is the Background page',
          style: TextStyle(fontSize: 20, color: Colors.black),
        ),
      ),
    );
  }
}