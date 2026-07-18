import 'package:flutter/material.dart';

import 'package:d_matka/features/play/engine/validators/game_validator.dart';
import 'package:d_matka/features/play/models/game_type.dart';
import 'package:d_matka/features/play/engine/generators/panna_generator.dart';

class ValidatorTestScreen extends StatefulWidget {
  const ValidatorTestScreen({super.key});

  @override
  State<ValidatorTestScreen> createState() => _ValidatorTestScreenState();
}

class _ValidatorTestScreenState extends State<ValidatorTestScreen> {
  final TextEditingController _controller = TextEditingController();

  GameType _selectedGame = GameType.singleAnk;

  String _message = "";

  bool? _isValid;

  void _validate() {
    final result = GameValidator.validate(
      gameType: _selectedGame,
      input: _controller.text,
    );

    setState(() {
      _isValid = result.isValid;
      _message = result.isValid ? "Valid Input" : result.message ?? "Invalid";
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Validator Test")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButtonFormField<GameType>(
              value: _selectedGame,
              decoration: const InputDecoration(
                labelText: "Game",
                border: OutlineInputBorder(),
              ),
              items: GameType.values.map((game) {
                return DropdownMenuItem(value: game, child: Text(game.title));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedGame = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Input",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _validate,
                child: const Text("Validate"),
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  final bets = PannaGenerator.generate(
                    gameType: _selectedGame,
                    input: _controller.text,
                  );

                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text("Generated Bets (${bets.length})"),
                      content: SizedBox(
                        width: double.maxFinite,
                        child: SingleChildScrollView(
                          child: SelectableText(bets.join("\n")),
                        ),
                      ),
                    ),
                  );
                },
                child: const Text("Generate"),
              ),
            ),
            const SizedBox(height: 30),

            if (_isValid != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _isValid!
                      ? Colors.green.shade100
                      : Colors.red.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isValid! ? Colors.green : Colors.red,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _isValid! ? Icons.check_circle : Icons.cancel,
                      color: _isValid! ? Colors.green : Colors.red,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        _message,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _isValid!
                              ? Colors.green.shade800
                              : Colors.red.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
