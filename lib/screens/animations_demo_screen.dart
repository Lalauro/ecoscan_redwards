import 'package:flutter/material.dart';
import 'package:ecoscan_rewards/core/animations/fade_slide_animation.dart';
import 'package:ecoscan_rewards/core/animations/scale_tap_animation.dart';

class AnimationsDemoScreen extends StatelessWidget {
  const AnimationsDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo de animaciones'),
      ),
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            FadeSlideAnimation(
              child: const Text(
                'Bienvenido a la pantalla de prueba',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),

            // ✅ BASE
            FadeSlideAnimation(
              delay: const Duration(milliseconds: 150),
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Esta tarjeta aparece con desplazamiento suave.'),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // RETO 1 
            FadeSlideAnimation(
              delay: const Duration(milliseconds: 0),
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Tarjeta 1 - aparece primero (0ms)'),
                ),
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideAnimation(
              delay: const Duration(milliseconds: 150),
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Tarjeta 2 - aparece segunda (150ms)'),
                ),
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideAnimation(
              delay: const Duration(milliseconds: 300),
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Tarjeta 3 - aparece última (300ms)'),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // RETO 2 — tarjeta que entra desde la izquierda
            FadeSlideAnimation(
              beginOffset: const Offset(-0.3, 0),
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Entré desde la izquierda ⬅️'),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // RETO 3 — comparar duraciones
            FadeSlideAnimation(
              duration: const Duration(milliseconds: 200),
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Animación rápida (200ms) ⚡'),
                ),
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideAnimation(
              duration: const Duration(milliseconds: 800),
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Animación lenta (800ms) 🐢'),
                ),
              ),
            ),
            const SizedBox(height: 24),

            ScaleTapAnimation(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Animación de toque funcionando'),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Presióname',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            //  RETO 4 — scaleFactor 
            ScaleTapAnimation(
              scaleFactor: 0.90,
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.all(16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Escala 0.90 — más dramático',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // RETO 5 — ScaleTapAnimation en una tarjeta completa
            ScaleTapAnimation(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tarjeta presionada')),
                );
              },
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber),
                      SizedBox(width: 12),
                      Text('Soy una tarjeta interactiva'),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

          ],
        ),
      ),
    );    
  }
}