import 'package:flutter/material.dart';
import 'package:newapp/core/constants/functions/push.dart';
import 'package:newapp/feature/home.dart';

class Welcomescreen extends StatelessWidget {
  const Welcomescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/person.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          Center(child: Image.asset('assets/carrot.png', color: Colors.white)),
          Positioned(
            bottom: 300,
            left: 20,
            right: 20,
            child: Center(
              child: Text(
                'Welcome \n to Our Store',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 280,
            left: 20,
            right: 20,
            child: Text(
              'Ger your groceries in as fast as one hour',
              textAlign: TextAlign.center,
              style: TextStyle(color: const Color.fromARGB(255, 148, 120, 120)),
            ),
          ),
          Positioned(
            bottom: 200,
            left: 30,
            right: 30,
            child: GestureDetector(
              onTap: () {
                pushreplace(context, Home());
              },
              child: Container(
                width: 450,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'Go To Home',
                    style: TextStyle(fontSize: 26, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
