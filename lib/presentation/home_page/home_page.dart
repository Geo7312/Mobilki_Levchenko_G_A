import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobilki/presentation/details_page/details_page.dart';

import '../../domain/models/card.dart';

part 'card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Color _color = Colors.deepPurple;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: _color, title: Text(widget.title)),
      body: const Body(),
    );
  }
}

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
      CardData(
        'Brainrot 1',
        descriptionText: 'tung tung tung sachur',
        imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/19/Tung_tung_tung_sahur.webp/839px-Tung_tung_tung_sahur.webp.png',
      ),
      CardData(
        'Brainrot 2',
        descriptionText: 'tralalero tralala',
        icon: Icons.hail,
        imageUrl: 'https://yandex-images.clstorage.net/JX4sS7233/06e9a1BsvOKh/9Ny61xNvOxEqiAoXSfqoOIckuTepfZM6WceK_aAMegkgoOyGzF0C4uzvL6kKJu18wnlJaCRKorTrXvaRjVmjhHDYfqMS-v7FO-1Kl3mqie1TFajyCThCnnwHfv0l2YpZNlZu8Z5LwHHraB0OnuN4-ce4-KkgfGQVzX0iJjhsISOVTutk1Zy5kC55WvQJWOr8NVQok_sKwgiMRc6p5099XZV1_-HsqJDDuGq_LA4B2SoH-19JAf820-9fokeqjCJihp7pxbbPawBcyJsHuVuJ73RFiEIJm_EZflaN2ERsr2y0xR_DDnkg0cmInx9OAXrohpgueOKvJtOMXbN0iFwSgnT8ieaHfuhxLjspN0mba01GhkrxOPoguJ0mLJrnTBxMJ9dOgf5ZMONZeQ0_X-P4qMd4TomAbtWCzI0x5ijuUUGU_9p2R9578EwrW2Q5mMqtBxSbQzk4w3qs9j7atB9f_zY1jeAOO1DjiVofjx9QajgViy5Yg3yXAGx_4lfLPWFDh607haavOxFcWLo3Sjtq_Td2WTAY2RC5XmcOWBXdXuxHBzzA38miIKrrPWzs8fg7RPgcq1BdBwKfPkI0GF4B85VdqYdk3cozPpg7pRuo6W8lhWhTyYrRKq1UzPnHzq-fF3XMMy6rY6Ioy10cPhGbKsUoXWkwbzdwrW0CFao9csCG74q3dwxLgy97SuQLW8s9FtY5Y-moUss9F405x98O7Balr8L-y1Iyipg-vG7R-Hi2ekyJIZ_nsv4sg8QKXaExl77KVud8mWNO6UsGy2h63NUV6ELbelLpHDbfGKePfM7HdD2RX3thoGuZTq09sTho1IpdOXJONRKM34C3OmywQye-m3RED7hDfArpBVg56s9nZcoDqolC-b60_vkF7WwdNWQ-UsyqALC4WW7Mn9Iaq3d5rolxr0fDneyytivtwMDGntlUZR1ZgP87yoYJeJvd9RZ50gqJQwgvNv9YM',
      ),
      CardData(
        'Brainrot 3',
        descriptionText: 'trippi troppa',
        icon: Icons.warning,
        imageUrl: 'https://i.pinimg.com/736x/ba/f3/7c/baf37c217af04ea8b19a02d40ef8f650.jpg',
      ),
    ];

    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: data.map((data) {
            return _Card.fromData(
              data,
              onLike: (String title, bool isLiked) =>
                  _showSnackBar(context, title, isLiked),
              onTap: () => _navToDetails(context, data),
            );
          }).toList(),
        ),
      ),
    );
  }

  void _navToDetails(BuildContext context, CardData data) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => DetailsPage(data)),
    );
  }

  void _showSnackBar(BuildContext context, String title, bool isLiked) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Post $title ${isLiked ? 'liked!' : 'disliked :('}',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          backgroundColor: Colors.deepPurple,
          duration: const Duration(seconds: 1),
        ),
      );
    });
  }
}