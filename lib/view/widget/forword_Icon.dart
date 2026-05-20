import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class forwoed_Icon extends StatelessWidget {
 final Function()? onTap;
  forwoed_Icon({
    super.key,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(15)),
        child: Icon(
          Ionicons.chevron_forward_outline,
        ),
      ),
    );
  }
}