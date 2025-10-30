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

  // Variables de Rive
  StateMachineController? controller;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;
  Artboard? mainArtboard;
  double _ratingValue = 0;

  // Reseteo del controller para poder accionar el trigger varias veces
  Future<void> _restartControllerAndTrigger(bool? isSuccess) async {
    if (mainArtboard == null) return;
    mainArtboard!.removeController(controller!);
    controller = StateMachineController.fromArtboard(mainArtboard!, 'Login Machine');
    if (controller != null) {
      mainArtboard!.addController(controller!);
      trigSuccess = controller!.findSMI('trigSuccess');
      trigFail = controller!.findSMI('trigFail');
    }

    await Future.delayed(const Duration(milliseconds: 50));

    // Accionar el trigger correspondiente
    if (isSuccess == null) return;
    if (isSuccess) {
      trigSuccess?.fire();
    } else {
      trigFail?.fire();
    }
  }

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
              // Agregado de la animación de Rive
              child: RiveAnimation.asset(
                'assets/animated_login_character.riv',
                fit: BoxFit.contain,
                onInit: (artboard) {
                  mainArtboard = artboard;
                  controller = StateMachineController.fromArtboard(
                    artboard, 'Login Machine');
                  // Añadir el controller a la animación
                  if (controller != null) {
                    artboard.addController(controller!);
                    trigSuccess = controller!.findSMI('trigSuccess');
                    trigFail = controller!.findSMI('trigFail');
                  }
                },
              ),
            ),

            const SizedBox(height: 20),

            // Texto de la pantalla
            const Text(
              '¿Cómo te sientes con nuestra app?',
              style: TextStyle(
                fontSize: 30,
                fontWeight:FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Estrellas de calificación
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
              // "If" para determinar qué trigger accionar según la calificación
              onRatingUpdate: (value) {
                setState(() {
                  _ratingValue = value;
                });
                if (value >= 4) {
                  _restartControllerAndTrigger(false);
                } else if (value <= 2) {
                  _restartControllerAndTrigger(true);
                } else {
                  _restartControllerAndTrigger(null);
                }
              },
            ),

            const SizedBox(height: 20),

            // Botones de acción
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                ),
              ),
              onPressed: (){},
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('Valóranos!',
                  style: const TextStyle(
                    fontSize: 50,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Botón de envío
            TextButton(
              onPressed: (){},
              child: const Text('No, gracias',
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.purple,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}