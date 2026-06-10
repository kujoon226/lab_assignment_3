import 'package:flutter/material.dart';

void main()
{
  runApp(MyApp());
}

class Affirmation
{
  final String message;
  final String image;

  Affirmation({
    required this.message,
    required this.image,
  });
}

List<Affirmation> affirmations =
[
  Affirmation(
    message: 'It is never too late.',
    image: 'assets/images/nature1.png',
  ),
  Affirmation(
    message: 'Lock in, you have 1 year before graduation.',
    image: 'assets/images/nature2.png',
  ),
  Affirmation(
    message: 'Fill out your resume and get internship.',
    image: 'assets/images/nature3.png',
  ),
];

class MyApp extends StatelessWidget
{
  @override
  Widget build(BuildContext context)
  {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Affirmations'),
        ),
        body: ListView.builder(
          itemCount: affirmations.length,
          itemBuilder: (BuildContext context, int index) {
            return Container(
              child: Column(
                children: [
                  Image.asset(
                    affirmations[index].image,
                    width: 350,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  Text(
                    affirmations[index].message,
                    style: TextStyle(
                      fontSize: 24,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}