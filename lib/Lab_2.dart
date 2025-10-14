import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Левченко Георгий ПИбд-31'),
    );
  }
}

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
      appBar: AppBar(
        backgroundColor: _color,
        title: Text(widget.title),
      ),
      body: const MyWidget(),
    );
  }
}

class _CardData {
  final String text;
  final String descriptionText;
  final IconData icon;
  final String? imageUrl;

  _CardData(
      this.text, {
        required this.descriptionText,
        this.icon = Icons.ac_unit_outlined,
        this.imageUrl,
      });
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
      _CardData(
        'Brainrot 1',
        descriptionText: 'tung tung tung sachur',
        imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/19/Tung_tung_tung_sahur.webp/839px-Tung_tung_tung_sahur.webp.png',
      ),
      _CardData(
        'Brainrot 2',
        descriptionText: 'tralalero tralala',
        icon: Icons.hail,
        imageUrl: 'https://yandex-images.clstorage.net/JX4sS7233/06e9a1BsvOKh/9Ny61xNvOxEqiAoXSfqoOIckuTepfZM6WceK_aAMegkgoOyGzF0C4uzvL6kKJu18wnlJaCRKorTrXvaRjVmjhHDYfqMS-v7FO-1Kl3mqie1TFajyCThCnnwHfv0l2YpZNlZu8Z5LwHHraB0OnuN4-ce4-KkgfGQVzX0iJjhsISOVTutk1Zy5kC55WvQJWOr8NVQok_sKwgiMRc6p5099XZV1_-HsqJDDuGq_LA4B2SoH-19JAf820-9fokeqjCJihp7pxbbPawBcyJsHuVuJ73RFiEIJm_EZflaN2ERsr2y0xR_DDnkg0cmInx9OAXrohpgueOKvJtOMXbN0iFwSgnT8ieaHfuhxLjspN0mba01GhkrxOPoguJ0mLJrnTBxMJ9dOgf5ZMONZeQ0_X-P4qMd4TomAbtWCzI0x5ijuUUGU_9p2R9578EwrW2Q5mMqtBxSbQzk4w3qs9j7atB9f_zY1jeAOO1DjiVofjx9QajgViy5Yg3yXAGx_4lfLPWFDh607haavOxFcWLo3Sjtq_Td2WTAY2RC5XmcOWBXdXuxHBzzA38miIKrrPWzs8fg7RPgcq1BdBwKfPkI0GF4B85VdqYdk3cozPpg7pRuo6W8lhWhTyYrRKq1UzPnHzq-fF3XMMy6rY6Ioy10cPhGbKsUoXWkwbzdwrW0CFao9csCG74q3dwxLgy97SuQLW8s9FtY5Y-moUss9F405x98O7Balr8L-y1Iyipg-vG7R-Hi2ekyJIZ_nsv4sg8QKXaExl77KVud8mWNO6UsGy2h63NUV6ELbelLpHDbfGKePfM7HdD2RX3thoGuZTq09sTho1IpdOXJONRKM34C3OmywQye-m3RED7hDfArpBVg56s9nZcoDqolC-b60_vkF7WwdNWQ-UsyqALC4WW7Mn9Iaq3d5rolxr0fDneyytivtwMDGntlUZR1ZgP87yoYJeJvd9RZ50gqJQwgvNv9YM',
      ),
      _CardData(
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
          children: data.map((e) => _Card.fromData(e)).toList(),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final String text;
  final String descriptionText;
  final IconData icon;
  final String? imageUrl;

  const _Card(
      this.text, {
        this.icon = Icons.ac_unit_outlined,
        required this.descriptionText,
        this.imageUrl,
      });

  factory _Card.fromData(_CardData data) => _Card(
    data.text,
    descriptionText: data.descriptionText,
    icon: data.icon,
    imageUrl: data.imageUrl,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white70,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.grey,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(.5),
              spreadRadius: 4,
              offset: const Offset(0, 5),
              blurRadius: 8,
            )
          ]
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 140,
                width: 100,
                child: Image.network(
                  imageUrl ?? '',
                  fit: BoxFit.fill,
                  errorBuilder: (_, __, ___) => const Placeholder(),
                ),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                Text(
                  descriptionText,
                  style: Theme.of(context).textTheme.bodyLarge,
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Icon(icon),
          ),
        ],
      ),
    );
  }
}