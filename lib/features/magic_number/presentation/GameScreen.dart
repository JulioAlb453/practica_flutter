import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/MagicNumberProvider.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameProvider = context.watch<MagicNumberProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Número Mágico',
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onPrimary,
          ),
        ),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        elevation: 0,
      ),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                colorScheme.primaryContainer.withOpacity(0.3),
                colorScheme.surface,
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(scale: animation, child: child),
                  );
                },
                child: _buildBodyByStatus(gameProvider, context),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBodyByStatus(MagicNumberProvider provider, BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    switch (provider.status) {
      case GameStatus.initial:
        return _InitialView(onStart: provider.startGame);
      case GameStatus.playing:
        return _PlayingView(provider: provider);
      case GameStatus.won:
        return _EndGameView(
          title: '¡Gané!',
          message: 'Adiviné tu número en ${provider.attempts} intentos.',
          color: colorScheme.primary,
          onRestart: provider.resetGame,
        );
      case GameStatus.lost:
        return _EndGameView(
          title: 'Me rindo',
          message: provider.minValue > provider.maxValue 
            ? '¡Parece que me diste pistas contradictorias!'
            : 'No logré adivinarlo en ${provider.maxAttempts} intentos.',
          color: colorScheme.error,
          onRestart: provider.resetGame,
        );
    }
  }
}

class _InitialView extends StatelessWidget {
  final VoidCallback onStart;
  const _InitialView({required this.onStart});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    
    return Column(
      key: const ValueKey('initial'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.psychology, size: 100, color: colorScheme.primary),
        const SizedBox(height: 24),
        Text(
          'Piensa en un número del 1 al 50.',
          textAlign: TextAlign.center,
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Lo voy a adivinar en menos de 7 intentos.',
          textAlign: TextAlign.center,
          style: textTheme.bodyLarge?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 48),
        FilledButton.icon(
          onPressed: onStart,
          icon: const Icon(Icons.play_arrow),
          label: const Text('¡Ya lo tengo!'),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        )
      ],
    );
  }
}

class _PlayingView extends StatelessWidget {
  final MagicNumberProvider provider;
  const _PlayingView({required this.provider});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      key: const ValueKey('playing'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Text(
              'Intento ${provider.attempts + 1} de ${provider.maxAttempts}',
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.secondary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 48),
        Text(
          '¿Tu número es el...?',
          style: textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        Text(
          '${provider.currentGuess}',
          style: textTheme.displayLarge?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 48),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _ActionButton(
              onPressed: provider.guessLower,
              color: colorScheme.tertiary,
              icon: Icons.arrow_downward,
              label: 'Más bajo',
            ),
            _ActionButton(
              onPressed: provider.guessCorrect,
              color: colorScheme.primary,
              icon: Icons.check,
              label: '¡Sí!',
              isPrimary: true,
            ),
            _ActionButton(
              onPressed: provider.guessHigher,
              color: colorScheme.secondary,
              icon: Icons.arrow_upward,
              label: 'Más alto',
            ),
          ],
        )
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Color color;
  final IconData icon;
  final String label;
  final bool isPrimary;

  const _ActionButton({
    required this.onPressed,
    required this.color,
    required this.icon,
    required this.label,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: isPrimary ? 80 : 64,
            height: isPrimary ? 80 : 64,
            decoration: BoxDecoration(
              color: isPrimary ? color : color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color, width: 2),
            ),
            child: Icon(
              icon,
              color: isPrimary ? Colors.white : color,
              size: isPrimary ? 40 : 32,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: isPrimary ? 16 : 14,
          ),
        ),
      ],
    );
  }
}

class _EndGameView extends StatelessWidget {
  final String title;
  final String message;
  final Color color;
  final VoidCallback onRestart;

  const _EndGameView({
    required this.title,
    required this.message,
    required this.color,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    
    return Column(
      key: const ValueKey('end'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          title.contains('Gané') ? Icons.celebration : Icons.sentiment_very_dissatisfied,
          size: 100,
          color: color,
        ),
        const SizedBox(height: 24),
        Text(
          title,
          style: textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          message,
          textAlign: TextAlign.center,
          style: textTheme.titleMedium,
        ),
        const SizedBox(height: 48),
        OutlinedButton.icon(
          onPressed: onRestart,
          icon: const Icon(Icons.refresh),
          label: const Text('Jugar de nuevo'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          ),
        )
      ],
    );
  }
}
