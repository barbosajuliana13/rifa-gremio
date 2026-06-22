import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projetogaejoju/domain/aulas.dart';

class BotaoPrincipal extends StatelessWidget {
  final VoidCallback? onTap;
  final IconData icone;
  final Color cor;

  const BotaoPrincipal({
    super.key,
    this.onTap,
    this.icone = Icons.star_border_outlined,
    this.cor = const Color(0xFF8D55DD),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: cor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(icone, size: 45, color: Colors.white),
        ),
      ),
    );
  }
}

// Botão de fase (menor)
class BotaoFase extends StatelessWidget {
  final VoidCallback? onTap;
  final IconData icone;
  final Color cor;

  const BotaoFase({
    super.key,
    this.onTap,
    this.icone = Icons.star_border_outlined,
    this.cor = Colors.deepPurple,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: cor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(icone, size: 30, color: Colors.white),
        ),
      ),
    );
  }