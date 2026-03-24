import 'package:flutter/material.dart';


class DesignerCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;

  const DesignerCard({
    super.key, 
    required this.title, 
    required this.subtitle, 
    required this.imageUrl
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40), 
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20, 
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Stack(
          children: [
                                                             
            Positioned.fill(
              child: Image.asset(imageUrl, fit: BoxFit.cover),
            ),
           
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                  ),
                ),
              ),
            ),
            
            Positioned(
              bottom: 60,
              left: 20,
              right: 20,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(color: Colors.black45, blurRadius: 10)],
                ),
              ),
            ),
            
            Positioned(
              bottom: 25,
              left: 20,
              right: 20,
              child: Text(
                subtitle,
                style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14),
              ),
            ),
          ],
        ),
        
      ),
    );
  }
}