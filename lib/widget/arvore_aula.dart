class ArvoreAula extends StatelessWidget {
  final List<bool> fasesConcluidas; // true = concluída, false = bloqueada
  final VoidCallback? onBotaoPrincipalTap;

  const ArvoreAula({
    super.key,
    required this.fasesConcluidas,
    this.onBotaoPrincipalTap,
  });

  @override
  Widget build(BuildContext context) {
    final fases = fasesConcluidas.length >= 3 ? fasesConcluidas : [false, false, false];

    return Column(
      children: [
        const SizedBox(height: 40),
        // Botão principal superior
        BotaoPrincipal(
          onTap: onBotaoPrincipalTap,
        ),
        BotaoFase(
          onTap: fases[0] ? () {} : null, // só clicável se concluída
          icone: fases[0] ? Icons.star : Icons.star_border_outlined,
        ),
        BotaoFase(
          onTap: fases[1] ? () {} : null,
          icone: fases[1] ? Icons.star : Icons.star_border_outlined,
        ),
        BotaoFase(
          onTap: fases[2] ? () {} : null,
          icone: fases[2] ? Icons.star : Icons.star_border_outlined,
        ),
        BotaoPrincipal(
          onTap: onBotaoPrincipalTap,
        ),
      ],
    );
  }
}