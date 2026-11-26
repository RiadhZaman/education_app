import 'package:flutter/material.dart';

class UserInfoCard extends StatelessWidget {
  const UserInfoCard({
    required this.infoTitle,
    required this.infoValue,
    required this.infoThemeColor,
    required this.infoIcon,
    super.key });

  final String infoTitle;
  final String infoValue;
  final Color infoThemeColor;
  final Widget infoIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      width: 155,
      decoration: BoxDecoration(
        color: Colors.blueAccent.shade100.withAlpha(170),
        border: Border.all( color: const Color(0xFFE4E6EA) ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: infoThemeColor,
                shape: BoxShape.circle,
              ),
              child: Center( child: infoIcon , ),
            ),

            const SizedBox(width: 15,),

            Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text( infoTitle,
                  style: const TextStyle(fontSize: 15,),
                ),
                Text( infoValue,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
