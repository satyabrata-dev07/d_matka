import 'package:flutter/material.dart';

import 'package:d_matka/features/play/models/bet.dart';
import 'package:d_matka/features/play/models/bet_entry.dart';
import 'package:d_matka/features/play/models/game_type.dart';
import 'package:d_matka/features/play/models/validation_result.dart';

import 'package:d_matka/features/play/engine/generators/bet_generator.dart';
import 'package:d_matka/features/play/engine/validators/game_validator.dart';

import 'widgets/bet_slip_card.dart';
import 'widgets/submit_button.dart';
import 'widgets/total_card.dart';
import 'widgets/input_card.dart';
import 'widgets/add_bet_button.dart';
import 'package:d_matka/shared/widgets/app_top_bar.dart';
import 'widgets/session_card.dart';
import 'package:d_matka/features/play/presentation/bet_slip_screen.dart';
import 'widgets/sangam_input_card.dart';

class GamePlayScreen extends StatefulWidget {
  final String marketName;
  final GameType gameType;
  final bool isOpenSession;
  final String timer;
  const GamePlayScreen({
    super.key,
    required this.marketName,
    required this.gameType,
    required this.isOpenSession,
    required this.timer,
  });

  @override
  State<GamePlayScreen> createState() => _GamePlayScreenState();
}

class _GamePlayScreenState extends State<GamePlayScreen> {
  final _numberController = TextEditingController();
  final _pointsController = TextEditingController();
  final _openPannaController = TextEditingController();
  final _openAnkController = TextEditingController();
  final _closeAnkController = TextEditingController();
  final _closePannaController = TextEditingController();
  ValidationResult? _validation;

  /// Current preview
  List<Bet> _previewBets = [];

  /// Bet slip
  final List<BetEntry> _entries = [];

  int _totalPoints = 0;

  @override
  void dispose() {
    _numberController.dispose();
    _pointsController.dispose();
    _openPannaController.dispose();
    _openAnkController.dispose();
    _closeAnkController.dispose();
    _closePannaController.dispose();
    super.dispose();
  }

  //------------------------------------------------------------
  /// LIVE PREVIEW
  //------------------------------------------------------------

  void _calculatePreview() {
    String input = "";

    if (widget.gameType == GameType.halfSangam) {
      // Open Half
      if (_openPannaController.text.isNotEmpty) {
        input =
            "${_openPannaController.text.trim()}-${_closeAnkController.text.trim()}";
      }
      // Close Half
      else {
        input =
            "${_openAnkController.text.trim()}-${_closePannaController.text.trim()}";
      }
    } else if (widget.gameType == GameType.fullSangam) {
      input =
          "${_openPannaController.text.trim()}-${_closePannaController.text.trim()}";
    } else {
      input = _numberController.text.trim();
    }

    final points = int.tryParse(_pointsController.text) ?? 0;

    ValidationResult validation;

    if (widget.gameType == GameType.halfSangam) {
      // Open Half
      if (_openPannaController.text.isNotEmpty) {
        validation = GameValidator.validatePanna(
          _openPannaController.text.trim(),
        );

        if (!validation.isValid) {
        } else {
          validation = GameValidator.validate(
            gameType: GameType.singleAnk,
            input: _closeAnkController.text.trim(),
          );
        }
      }
      // Close Half
      else {
        validation = GameValidator.validate(
          gameType: GameType.singleAnk,
          input: _openAnkController.text.trim(),
        );

        if (validation.isValid) {
          validation = GameValidator.validatePanna(
            _closePannaController.text.trim(),
          );
        }
      }
    } else if (widget.gameType == GameType.fullSangam) {
      validation = GameValidator.validatePanna(
        _openPannaController.text.trim(),
      );

      if (validation.isValid) {
        validation = GameValidator.validatePanna(
          _closePannaController.text.trim(),
        );
      }
    } else {
      validation = GameValidator.validate(
        gameType: widget.gameType,
        input: input,
      );
    }

    if (!validation.isValid || points <= 0) {
      setState(() {
        _validation = validation;
        _previewBets = [];
      });
      return;
    }

    final generated = BetGenerator.generate(
      gameType: widget.gameType,
      input: input,
      points: points,
    );

    setState(() {
      _validation = validation;
      _previewBets = generated;
    });
  }

  int _getInputMaxLength() {
    switch (widget.gameType) {
      case GameType.singleAnk:
        return 1;

      case GameType.jodi:
        return 2;

      case GameType.singlePanna:
      case GameType.doublePanna:
      case GameType.triplePanna:
        return 3;

      case GameType.spMotor:
      case GameType.dpMotor:
        return 10;

      default:
        return 10;
    }
  }
  //------------------------------------------------------------
  /// ADD
  //------------------------------------------------------------

  void _addBet() {
    if (_previewBets.isEmpty) return;

    String input = "";

    if (widget.gameType == GameType.halfSangam) {
      // Open Half
      if (_openPannaController.text.isNotEmpty) {
        input =
            "${_openPannaController.text.trim()}-${_closeAnkController.text.trim()}";
      }
      // Close Half
      else {
        input =
            "${_openAnkController.text.trim()}-${_closePannaController.text.trim()}";
      }
    } else if (widget.gameType == GameType.fullSangam) {
      input =
          "${_openPannaController.text.trim()}-${_closePannaController.text.trim()}";
    } else {
      input = _numberController.text.trim();
    }

    final points = int.parse(_pointsController.text);

    setState(() {
      _entries.add(
        BetEntry(
          gameType: widget.gameType,
          input: input,
          points: points,
          generatedBetCount: _previewBets.length,
        ),
      );

      _recalculateTotals();

      _openPannaController.clear();
      _openAnkController.clear();
      _closeAnkController.clear();
      _closePannaController.clear();
      _pointsController.clear();
      _previewBets.clear();

      _validation = null;
    });
  }

  //------------------------------------------------------------
  /// DELETE
  //------------------------------------------------------------

  void _deleteBet(int index) {
    setState(() {
      _entries.removeAt(index);

      _recalculateTotals();
    });
  }

  Future<void> _openBetSlip() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BetSlipScreen(
          entries: _entries,
          onDelete: (index) {
            _deleteBet(index);
          },
        ),
      ),
    );

    // Refresh GamePlayScreen after returning from View All.
    if (mounted) {
      setState(() {
        _recalculateTotals();
      });
    }
  }
  //------------------------------------------------------------
  /// TOTALS
  //------------------------------------------------------------

  void _recalculateTotals() {
    _totalPoints = 0;

    for (final entry in _entries) {
      _totalPoints += entry.generatedBetCount * entry.points;
    }
  }

  //------------------------------------------------------------
  /// SUBMIT
  //------------------------------------------------------------

  void _submitBet() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Backend integration coming next.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar(title: widget.gameType.title),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SessionCard(
                marketName: widget.marketName,
                isOpenSession: widget.isOpenSession,
                timer: widget.timer,
              ),

              const SizedBox(height: 18),
              //--------------------------------------------------
              // Title
              //--------------------------------------------------

              //--------------------------------------------------
              // Number
              //--------------------------------------------------
              if (widget.gameType == GameType.halfSangam ||
                  widget.gameType == GameType.fullSangam)
                SangamInputCard(
                  isHalfSangam: widget.gameType == GameType.halfSangam,

                  openPannaController: _openPannaController,
                  openAnkController: _openAnkController,
                  closeAnkController: _closeAnkController,
                  closePannaController: _closePannaController,

                  pointsController: _pointsController,

                  onChanged: _calculatePreview,
                )
              else
                InputCard(
                  maxLength: _getInputMaxLength(),

                  numberController: _numberController,
                  pointsController: _pointsController,
                  label: widget.gameType.title,
                  errorText: _validation?.isValid == false
                      ? _validation!.message
                      : null,
                  onNumberChanged: (_) => _calculatePreview(),
                  onPointsChanged: (_) => _calculatePreview(),
                ),
              //--------------------------------------------------
              // Live Preview
              //--------------------------------------------------

              //--------------------------------------------------
              // Add Button
              //--------------------------------------------------
              AddBetButton(
                enabled: _previewBets.isNotEmpty,
                onPressed: _addBet,
              ),

              const SizedBox(height: 12),

              //--------------------------------------------------
              // Bet Slip
              //--------------------------------------------------
              Expanded(
                child: BetSlipCard(
                  entries: _entries,
                  onDelete: _deleteBet,
                  onViewAll: _openBetSlip,
                ),
              ),

              const SizedBox(height: 16),

              //--------------------------------------------------
              // Totals
              //--------------------------------------------------
              TotalCard(entryCount: _entries.length, totalPoints: _totalPoints),

              const SizedBox(height: 16),

              //--------------------------------------------------
              // Submit
              //--------------------------------------------------
              SubmitButton(enabled: _entries.isNotEmpty, onPressed: _submitBet),
            ],
          ),
        ),
      ),
    );
  }
}
