import 'package:flutter/material.dart';

class Productcard extends StatelessWidget {
  final String title;
  final double price;
  final String photo;
  final Color backgroundColor;
  const Productcard({
    super.key,
    required this.title,
    required this.price,
    required this.photo,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 15,
      ),
      child: Card(
        shadowColor: Colors.blueGrey,
        color: backgroundColor,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                '$price ৳',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(
                height: 10,
              ),
              Center(
                child: Image.asset(
                  photo,
                  height: 175,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
