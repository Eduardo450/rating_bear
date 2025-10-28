import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class RateBear extends StatefulWidget {
  const RateBear({super.key});

  @override
  State<RateBear> createState() => _RateBearState();
}

class _RateBearState extends State<RateBear> {
  @override

  //Cerebro de la lógica de las animaciones
  StateMachineController? controller;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;

  void onInit(Artboard artboard) {
    controller = StateMachineController.fromArtboard(artboard, 'Login Machine');
    if (controller == null) return;
    artboard.addController(controller!);
    trigSuccess = controller!.findSMI('trigSuccess');
    trigFail = controller!.findSMI('trigFail');
  }

  // The rating value
  double? _ratingValue;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: size.height * 0.4,
              child: RiveAnimation.asset(
                'assets/animated_login_character.riv',
                fit: BoxFit.contain,
                onInit: onInit,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '¿Cómo te sientes con nuestra app?',
              style: TextStyle(
                fontSize: 30,
                fontWeight:FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            RatingBar(
              initialRating: 0,
              direction: Axis.horizontal,
              allowHalfRating: false,
              itemCount: 5,
              itemSize: 80,
              ratingWidget: RatingWidget(
                full: const Icon(Icons.star, color: Colors.orange),
                half: const Icon(
                  Icons.star_half,
                  color: Colors.orange,
                  ),
                empty: const Icon(
                  Icons.star_outline,
                  color: Colors.grey,
                  )),
              onRatingUpdate: (value) {
                setState(() {
                  _ratingValue = value;
                });
              },
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                )
              ),
              onPressed: (){},
              child: Text('Valóranos!'))
          ],
        ),
      ),
    );
  }
}