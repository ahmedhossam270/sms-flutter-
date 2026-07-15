import 'package:flutter/material.dart';

class InfoTile extends StatelessWidget {
  final String image;
  final String title;
  final String value;

  const InfoTile({
    super.key,
    required this.image,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65,
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
      ),
      child: Row(
        children: [

          Image.asset(
            image,
            width: 24,
            height: 24,
            fit: BoxFit.contain,
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: Color(0xff2B2B2B),
              ),
            ),
          ),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xff555555),
              ),
            ),
          ),
        ],
      ),
    );
  }
}